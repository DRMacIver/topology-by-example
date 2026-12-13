"""Check witnesses whose top cycle meets every vertex of a summand."""

from __future__ import annotations

import argparse
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).parent))
import gen_finite_t0_regular as regular  # noqa: E402
from finite_poset_search import Order  # noqa: E402

torsion = regular.torsion
fixed = torsion.fixed
higher = fixed.higher
projected = fixed.projected
PREFIX = "ReducedSupport"
PARTS = 3
ROWS: dict[int, Order] = {
    35135488: (1, 2, 4, 8, 16, 32, 64, 133, 261, 521, 1033, 2066, 4114, 8226, 16418, 32836,
        65604, 131140, 262216, 524360, 1048648, 2097232, 4194384, 8388688, 16777312, 33554528,
        67108960, 134217740, 268435504, 536870972, 1207960205, 2281702669, 4563413042,
        8858390578, 17314381900, 34494545996, 68854874188, 137726263408, 275184091248,
        550099746928, 1100048499901, 2199560127293, 4398583400510, 8796629905470,
        17592725045372, 35184913285244, 70369289502844, 140738059042940, 281475530883196,
        562950558449788),
    35135616: (1, 2, 4, 8, 16, 32, 64, 160, 261, 517, 1033, 2057, 4114, 8210, 16418, 32802,
        65604, 131140, 262212, 524360, 1048648, 2097224, 4194384, 8388688, 16777296, 33554528,
        67108960, 134217824, 268435468, 536870960, 1073741884, 2415920397, 4563405325,
        9126826034, 17716781106, 34628763724, 68989091916, 137709748300, 275452526704,
        550368182384, 1100199493744, 2200096999741, 4399120254525, 8797166800958,
        17593259810878, 35185450090620, 70369826570364, 140738579005564, 281476118085756,
        562951061766268, 1125901116899452),
    35136512: (1, 2, 4, 8, 16, 32, 64, 133, 261, 521, 1033, 2066, 4114, 8226, 16418, 32836,
        65604, 131140, 262216, 524360, 1048648, 2097232, 4194384, 8388688, 16777312, 33554528,
        67108960, 134217740, 268435504, 536870972, 1073741957, 2147483909, 4294967817,
        8589935625, 17179871250, 34359742482, 68719484962, 137438969890, 274877939780,
        549755879492, 1099511758916, 2199023517768, 4398047035464, 8796094070856,
        17592188141648, 35184376283216, 70368752566352, 140737505132640, 281475010265184,
        562950020530272, 1125900041061005, 2251799947904269, 4503599895816242, 9007199523196978,
        18014398643994700, 36028797153771596, 72057594173325388, 144115188363165808,
        288230376457896048, 576460752647356528, 1152921505143719101, 2305843009750565693,
        4611686018964277310, 9223372037391659070, 18446744074248552572, 36893488147960299644,
        73786976295383531644, 147573952590247100540, 295147905179906998396,
        590295810359310680188),
    35136640: (1, 2, 4, 8, 16, 32, 64, 160, 261, 517, 1033, 2057, 4114, 8210, 16418, 32802,
        65604, 131140, 262212, 524360, 1048648, 2097224, 4194384, 8388688, 16777296, 33554528,
        67108960, 134217824, 268435468, 536870960, 1073741884, 2147483909, 4294967813,
        8589935625, 17179871241, 34359742482, 68719484946, 137438969890, 274877939746,
        549755879492, 1099511758916, 2199023517764, 4398047035464, 8796094070856,
        17592188141640, 35184376283216, 70368752566352, 140737505132624, 281475010265184,
        562950020530272, 1125900041060448, 2251800082121997, 4503599895808525, 9007199791632434,
        18014399046393906, 36028797287989324, 72057594307543116, 144115188346650700,
        288230376726331504, 576460752915791984, 1152921505294712944, 2305843010287438141,
        4611686019501131325, 9223372037928554558, 18446744074783318078, 36893488148497105020,
        73786976295920599164, 147573952590767063164, 295147905180494200956,
        590295810359813996668, 1180591620718621360252),
    35136704: (1, 2, 4, 8, 16, 32, 64, 131, 259, 577, 1089, 2113, 4114, 8228, 16396, 32780,
        65608, 131144, 262224, 524368, 1048656, 2097248, 4194400, 8388704, 16777233, 33554472,
        67108921, 134217746, 268435492, 536870984, 1073741955, 2147483907, 4294967873,
        8589935681, 17179871297, 34359742482, 68719484964, 137438969868, 274877939724,
        549755879496, 1099511758920, 2199023517776, 4398047035472, 8796094070864,
        17592188141664, 35184376283232, 70368752566368, 140737505136787, 281474993750609,
        562949971248209, 1125899924146257, 2251799847264300, 4503599663153256, 9007199292555368,
        18014398576595259, 36028797086139001, 72057594105169017, 144115188143005757,
        288230376221180025, 576460752375251065, 1152921504683393145, 2305843009415020731,
        4611686019031369849, 9223372037190336573, 18446744073843769362, 36893488147687538724,
        73786976295375077448, 166020696663520182290, 332041393327040364580,
        664082786654080729160, 1199038364791271850259, 2398076729582543732780,
        4796153459165062234216),
    35135680: (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768,
        65536, 131072, 262144, 524288, 1310720, 2621440, 4194561, 8389121, 16778242, 33556482,
        67112964, 134234116, 268468232, 536936456, 1073745936, 2147491872, 4294975552,
        8589967376, 17179885600, 34359869504, 68719542400, 137439216128, 274878169344,
        549756340224, 1099512153088, 2199023386752, 4398046773325, 8796093546674,
        17592186306304, 37383395475584, 70781073883905, 142386806656002, 303607551885133,
        585249835188045, 1152909899988914, 2281512431779762, 4505936022728956),
    2182619136: (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2053, 4101, 8201, 16393, 32786,
        65554, 131106, 262178, 525316, 1049604, 2098180, 4195336, 8389640, 16778248, 33555472,
        67109904, 134218768, 268436512, 536871968, 1073742880, 2147483660, 4294967344,
        8589934652, 17179869376, 34359738560, 68719477504, 137438954240, 274877908032,
        549755815040, 1099511629056, 2199023257088, 4400194005005, 8798240526349,
        17596481175602, 35188667383858, 70370896380940, 140739645277196, 281477143069708,
        562954550379568, 1125904805790768, 2251805316613168, 4503608217323581, 9007207844687933,
        18014407099711550, 36028805609095230, 72057602661942332, 144115196734997564,
        288230384876913724, 576460761434424380, 1152921513473606716, 2305843018894148668,
        4611686069966995648, 9223372243013206784, 18446744365767328960, 36893488731534656704,
        73786977463069312768, 147573954926138623744, 295147906003986547904,
        590295813657240536832, 1535691445012493501632, 2716283065729904805056,
        5543246597654413575936, 10265613080524058789632, 22786340617925896963264,
        41675806549404477818048, 90545843289308027422464, 166103707015222350841600),
}


def header(imports: list[str], title: str, description: str) -> str:
    return regular.header(imports, title, description).replace("gen_finite_t0_regular.py",
                                                               "gen_finite_t0_top_cycle.py")


def supporting_masks(c: Order) -> list[int]:
    """Choose a nonzero coefficient witnessing each vertex of the top cycle."""
    cert = higher.hom.FastCertificate(c, 500).cert
    [free] = cert.free
    assert cert.level(free) == cert.top == 3
    return [next(sum(1 << x for x in simplex) for simplex, coeff in cert.z[free].items()
                 if v in simplex and coeff) for v in range(len(c))]


def support_proof(i: int, c: Order) -> str:
    name = f"core{i:02d}"
    p = projected.cert.Poset(c)
    tokens, _ = projected.cert.hfpp_certificate(p)
    problem = projected.problem_text(p, strict=True, accepted=[], name=name + "Aut")
    return projected.wrap(f"""{problem}
theorem {name}_matches : {name}Aut.Matches {name} = true := by decide +kernel

/-- One triangle through each vertex with nonzero coefficient. -/
def {name}Masks : List ℕ := {projected.nat_list(supporting_masks(c))}

theorem {name}_fpp : OrderFixedPointProperty {name}.Space := by
  apply HomologyCert.fixedPointProperty_of_topSupport (k := 2)
    (HomologyCert.FCert.sound HomologyCert.SupportPi{i}.ok) (ms := {name}Masks)
  · decide +kernel
  · exact MapSearch.Code.orderAutomorphismFixedPointProperty_of_run {name}_matches
      (tokens := {projected.nat_list(tokens)}) (by decide +kernel) rfl rfl
""")


def generate_part(index: int, cores: list[Order], labels: dict[int, int]) -> str:
    c = cores[index]
    name = f"core{index:02d}"
    em = regular.gc.Emitter()
    imports = [regular.PREFIX + "Groups", "ReducedTopCycle"]
    if index == 2:
        imports.append(PREFIX + "1")
    em.add(header(imports, f"Top cycle and fixed points, part {index + 1}",
                  """The top cycle of a fifty-point summand uses every vertex.
A map missing a vertex therefore kills reduced rational homology."""))
    torsion.emit_components(em, [(index, c)], "SupportPi", regular.target)
    namespace = f"TopologyByExample.FinitePoset.{PREFIX}{index}"
    body = [em.render(), f"""namespace {namespace}

open MapSearch Pi1Cert.Examples

/-- Core of the fixed-point argument. -/
abbrev {name} := supportPi{index}Code
"""]
    if index < 2:
        body.append(support_proof(index, c))
    else:
        # Removing vertex 10 separates the two small pieces from the large one.
        from finite_t0_reduce import bits, connected_components, upper_sets

        adj = tuple(x | y for x, y in zip(c, upper_sets(c), strict=True))
        cut = 1 << 10
        parts = connected_components(adj, ((1 << len(c)) - 1) ^ cut)
        x, y, z = sorted(parts, key=int.bit_count)
        a, b = list(bits(x | y | cut)), list(bits(z | cut))
        assert projected.restrict(c, b) == cores[1]
        body.append(regular.wedge_proof(name, c, 10, a, b, known=PREFIX + "1.core01"))
    words = [w for w, i in labels.items() if i == index]
    return higher.finite.row_body(body, namespace, [(f"supportPi{index}", c)], ROWS, words,
                                  try_squares=True, fixed=(projected.CoreClass(index, c),),
                                  reuse_free_aut=True, reverse_domains=True)


def aggregate() -> str:
    parts = [regular.PREFIX, *(f"{PREFIX}{i}" for i in range(PARTS))]
    result = header(parts, "Top cycles and fixed points",
                    "Check the cumulative list of words for repetitions.")
    total = (higher.mixed.count() + len(higher.weak.ROWS) + len(higher.ROWS)
             + len(fixed.ROWS) + len(torsion.ROWS) + len(regular.ROWS) + len(ROWS))
    return higher.mixed.combine(result, PREFIX, parts[1:] + [regular.PREFIX], total)


def generate() -> dict[Path, str]:
    cores, labels = torsion.partition(ROWS)
    base = "FiniteT0" + PREFIX
    files = {higher.finite.DIRECTORY / f"{base}{i}.lean": generate_part(i, cores, labels)
             for i in range(PARTS)}
    files[higher.finite.DIRECTORY / f"{base}.lean"] = aggregate()
    return files


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--study", type=Path)
    args = parser.parse_args()
    if args.study:
        higher.finite.check_snapshot(args.study, ROWS)
    for path, text in generate().items():
        if args.check:
            if not path.exists() or path.read_text() != text:
                raise SystemExit(f"stale generated file {path}")
        elif not path.exists() or path.read_text() != text:
            path.write_text(text)
    print(f"{len(ROWS)} full words using {len(torsion.partition(ROWS)[0])} additional cores")


if __name__ == "__main__":
    main()
