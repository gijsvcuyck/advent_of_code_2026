set serveroutput on
declare
    testinput constant varchar2 := 'rybryb';
    realinput constant varchar2 := 'rgoogrovyrvrrgyorvrrgroryorvyvrrovyroggoogogoygrovyyogyoovogrvrorogyrogggygooyvvvgygvvygoogoorvoroyovorryorrryryvyygrvrvgrrgoyrgooyovvgggvyrrgoyrrgyvvryrgvyovryogrryrrovyrvoyroovrvgorygyyrgggooggyrryyyygovvoyoyrroryvoorygvgvrryyggrrrvggoovrovyyvgrrygvvygoyyygooyyrroyoyoogggyggyvryvyoggyryvrgoygrogyovvrryyrogrgyvyvoggyryyggyyyryvrgoyvyoygryygorgogygooyrrvggryyyvrrryogvyrgvyggyvyorggoygorrovyyryyyyrogryygvyyvggyvygyogyryoyvggrryorovyyvroyygvgvgryrygggyyyyvggogvgovrovoggvrgyogyvorvroroorrrrrrvryyyyoyvgrgoooggggogryyygrororyvygoorvvyoygyygoyvyygryryvvoooyorrgyovroyorygrrrgrooyooryvyyoogovyyvgrgyyryoroyrgryggvrvyygvggroggyyyrgyovooogyoogvgrroroogyvyryrrgrvoggoryygvvrooorvgyryyvrrrorvgvrygyoogvygyoooryoooyrogoyyovgvrryrgrgyggoygryyoyrggrvgrvyyyggvvrgrvvorvyoyrrooyooooyyoygryrrrgogoggorroovyggyvyygggyggoygovyyyogryyoyvrgyygyoooryyorygrvyvgyyoygyyyyyyovygoyrvygyyvvvvrgyorgyrvrgyryyyoovogggovvyvorrgrogrgorgvgyvygvgggogyrgrrvvyyrvgorgyvorgyryggvgoyvooygrvyrrvrrrvyvyovvyyvoyygyrryrororgrgorvyryoyryryrgyyrgyyyyryovygrrogyovrygyovggygrrvryrovyygrgvyrvgyrorrggvrgovyyoyvogryvg';
    input constant varchar2 :=  realinput;
    encodedinput constant VARCHAR2 := translate(input,'roygbv','012345');
    distance NUMBER := 0;
    nextstep number;
    CURSOR sqlinput IS
        SELECT SUBSTR(translate(encodedinput,'0','6'), LEVEL, 1) AS ch, count(*) as count
        CONNECT BY LEVEL <= LENGTH(encodedinput)
        group by ch
        order by ch desc;
    longway number :=0;
    lastpoint number := 6;

begin
    for i in 1..length(encodedinput) loop
        nextstep :=  mod( 6 + substr(encodedinput,i,1) - mod(distance,6),6);
        if (nextstep = 0) then nextstep:=6; end if;
        distance := distance + nextstep;
    end loop;
    utils.print('final distance:' || distance);
    for r in sqlinput loop
        nextstep := (r.count-1) *6 + 6- (lastpoint-r.ch);
        longway := longway + nextstep;
        lastpoint := r.ch;
    end loop;
    utils.print('long way around:' || longway);
end;
/