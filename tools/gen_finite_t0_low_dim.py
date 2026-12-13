"""Certify semiregular, dimension-one rows with fixed-point-free automorphisms."""

import argparse

import gen_finite_t0_higher as higher

# Semiregular representatives in the reduced witness pool, indexed by their full word.
ROWS = {
    # 080e562d
    67122304: (1, 2, 4, 8, 16, 32, 68, 136, 259, 515, 1041, 2082, 4097, 8194, 16404, 32808, 65556,
        131112, 262164, 524328, 1048596, 2097192, 4198401, 8396802, 16842772, 33685544, 67112977,
        134225954, 268517396, 537034792, 1074020372, 2148040744, 4296032276, 8592064552,
        17180983316, 34361966632, 68719804436, 137439608872, 274879217684, 549758435368,
        1099780145172, 2199560290344, 4399120531476, 8798241062952, 17596482076692,
        35192964153384, 70385925160980, 140771850321960, 281543696515092, 563087393030184,
        1125991176290324, 2251982352580648, 4503893028716564, 9007786057433128, 18014673388699668,
        36029346777399336, 90072267426627604, 180144534853255208, 306245122823372820,
        612490245646745640),
    # 04622f61
    1195390080: (1, 2, 4, 8, 16, 32, 65, 130, 260, 520, 1041, 2082, 4099, 8195, 16404, 32808,
        65556, 131112, 262164, 524328, 1048596, 2097192, 4198403, 8396803, 16842772, 33685544,
        67121155, 134230019, 268517396, 537034792, 1074020372, 2148040744, 4296032276, 8592064552,
        17180983316, 34361966632, 68719804436, 137439608872, 274879217684, 549758435368,
        1099780145172, 2199560290344, 4399120531476, 8798241062952, 17596482076692,
        35192964153384, 70385925160980, 140771850321960, 281543696515092, 563087393030184,
        1125991176290324, 2251982352580648, 4503893028716564, 9007786057433128, 18014673388699668,
        36029346777399336, 90072267426627604, 180144534853255208, 306245122823372820,
        612490245646745640),
    # 0581ed2e
    2214605952: (1, 2, 4, 8, 16, 32, 68, 136, 273, 546, 1025, 2050, 4099, 8195, 16404, 32808,
        65556, 131112, 262164, 524328, 1048596, 2097192, 4195329, 8390658, 16781315, 33562627,
        67174420, 134348840, 268436497, 536872994, 1073754115, 2147495939, 4295049236, 8590098472,
        17180147732, 34360295464, 68720541716, 137441083432, 274879021076, 549758042152,
        1099511955476, 2199023910952, 4398047821844, 8796095643688, 17596481093652,
        35192962187304, 70385924325396, 140771848650792, 281543697252372, 563087394504744,
        1126174785863700, 2252349571727400, 4504699139325972, 9009398278651944, 18015858799755284,
        36031717599510568, 72062288438575124, 144124576877150248, 288234774199533588,
        576469548399067176, 1441156278806380564, 2882312557612761128, 4899921965153075220,
        9799843930306150440),
    # 3e5ba19e
    3342873728: (1, 2, 4, 8, 17, 34, 76, 140, 261, 522, 1029, 2058, 4101, 8202, 16389, 32778,
        65612, 131212, 263173, 526346, 1048780, 2097356, 4195589, 8391178, 16781573, 33563146,
        67125509, 134251018, 268452869, 536905738, 1073746949, 2147493898, 4294987781, 8589975562,
        17180917964, 34361835724, 68723672325, 137447344650, 274894688517, 549789377034,
        1099578753285, 2199157506570, 4398314963973, 8796629927946, 17593259791365,
        35186519582730, 70368747323596, 140737491501260, 281476402795781, 562952805591562,
        1125904491238661, 2251808982477322, 4503603922358277, 9007207844716554, 22518002431840261,
        45036004863680522, 76561199105332485, 153122398210664970),
}


def generate():
    import gen_finite_t0_compact as compact

    files = {}
    for i, (word, down) in enumerate(ROWS.items()):
        name = f"FastLowDim{i}"
        namespace = "TopologyByExample.FinitePoset." + name
        header = higher.graphs.header(
            ["FullPi1CertSphere", "FullAsphericalTorsionFinite", "ReducedFreeObstruction",
             "FastLiteral", "FastPieces", "FastPerm", "FastPairs"],
            f"A dimension-one witness for word {word}",
            """An automorphism moves every point, and all automorphisms commute.
The core has nonzero higher integral homology. Its fundamental group
is free, which excludes asphericity in the presence of higher homology.""")
        header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_low_dim.py")
        header = header.replace("module\n", "module\n\npublic import "
                                "TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1)
        core = higher.pi.core(down)
        em = higher.pi.gc.Emitter()
        higher.emit_core_body(em, [(i, core)], "LowDim", direct_trivial=True)
        proof = em.render()
        body = [header, proof, f"namespace {namespace}\n\nopen MapSearch Pi1Cert.Examples\n"]
        text = higher.finite.row_body(body, namespace, [(f"lowDim{i}", core)], ROWS, [word],
                                      reuse_free_aut=True, compact_maps=True)
        text = text.replace("orderAutomorphismsCommute_of_involutions",
                            "orderAutomorphismsCommute_of_run")
        text = compact.reuse_upper_sets(compact.column_checks(text), packed=True)
        files[higher.finite.DIRECTORY / f"FiniteT0{name}.lean"] = compact.group_literals(text)
    return files


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for path, data in generate().items():
        if args.check:
            if data != path.read_text():
                raise SystemExit(f"stale generated file {path}")
        else:
            path.write_text(data)
