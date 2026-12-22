"""Grow full cubes across recipe families. See notes/full-cubes/growth.md."""

import argparse
from dataclasses import replace
import json
from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.cube_growth import Growth, Sums, Witnesses
from topology_by_example.cube_recipes import (
    CLOPEN_AXES, COMPACT_OPEN, _inputs, additional_suppliers, correction_laws, matrix,
    relaxed_matrices, replay_many, suppliers,
)
from topology_by_example.finite_sums import EULER, HFPP, sum_laws
from topology_by_example.full_cubes import Frontier, Pool, contexts
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf

DIRECTORY = Path(__file__).resolve().parents[1] / "notes/full-cubes"
REPEAT = "product(discrete-naturals,real-line)"
ADDITIONAL = ("open-extension(closed-extension(radial-layers))",
              "open-extension(closed-extension(ordinal-layers))",
              "private-extension(nat-upper-alexandrov)",
              "private-extension(incidence-fan)",
              "product(private-extension(incidence-fan),indiscrete-pair)",
              "product(private-extension(four-point-y-poset),unit-interval)",
              "private-extension(permutation-label-space)",
              "product(private-extension(finite-permutation-labels),indiscrete-pair)",
              "product(private-extension(dual-permutation-labels),indiscrete-pair)",
              "product(private-extension(partial-permutation-labels),indiscrete-pair)",
              "product(private-extension(open-extension(right-order-integers)),finite-permutation-labels)",
              "product(open-extension(shared-fortissimo-interval),finite-permutation-labels)",
              "product(closed-infinite-broom,finite-permutation-labels)",
              "cocountable-coarsening(antipodal-sequences)",
              "private-extension(compact-antipodal-sequences)",
              "private-extension(antipodal-sequences-with-cocountable-point)",
              "product(private-extension(nat-upper-alexandrov),unit-interval)",
              "open-extension(shared-fortissimo-interval)",
              "circle-extension(tagged-rational-fan)", "circle-extension(rigid-ordered-tree)",
              "sum(tagged-rational-fan,rigid-cardinal-tree-dense-point-extension)",
              "sum(rigid-hilbert-cube,rigid-cardinal-tree-dense-point-extension)",
              "sum(rigid-bouquet-plane,rigid-cardinal-tree-dense-point-extension)",
              "sum(rigid-compact-comb-attachment,open-extension(tagged-rational-fan))",
              "sum(circle-extension(tagged-rational-fan),rigid-six-point-order)",
              "sum(rigid-fan-earring-extension,rigid-non-coherent)",
              "product(countable-star,higman-four-block-complex)",
              "product(indiscrete-supercontinuum,higman-four-block-complex)",
              "point-star(acyclic-higman-order)", "private-extension(affine-order)",
              "point-star(projective-plane-face-order)",
              "private-extension(point-star(projective-plane-face-order))",
              "product(point-star(acyclic-higman-order),indiscrete-pair)",
              "product(point-star(projective-plane-face-order),indiscrete-pair)",
              "private-extension(higman-chain)", "private-extension(plane-chain)",
              "product(higman-chain,indiscrete-pair)",
              "product(plane-chain,indiscrete-pair)",
              "two-pole-extension(plane-chain)",
              "product(aspherical-higman-chain,indiscrete-pair)",
              "private-extension(aspherical-higman-chain)",
              "product(private-extension(aspherical-higman-chain),indiscrete-pair)",
              "product(scott-leaves,indiscrete-pair)",
              "product(private-extension(branched-integer-spine),indiscrete-pair)",
              "product(private-extension(dyadic-circle-chain),indiscrete-pair)",
              "product(private-extension(zigzag-of-circles),indiscrete-pair)",
              "product(private-extension(stage-shift-labels),indiscrete-pair)",
              "product(private-extension(closed-extension(opc-discrete-naturals)),indiscrete-pair)",
              "product(acyclic-higman-order,shared-fortissimo-interval)",
              "product(acyclic-higman-order,nat-upper-alexandrov)",
              "product(complex-projective-plane,discrete-power-set-reals)",
              "product(complex-projective-plane,closed-infinite-broom)",
              "product(integer-scott,acyclic-higman-order)",
              "sum(rigid-countable-bouquet,right-order-integers)",
              "point-star(real-projective-plane)", "point-star(antipodal-sign-triples)",
              "product(complex-projective-plane,cofinite-naturals)",
              "private-extension(point-star(acyclic-higman-order))",
              "private-extension(point-star(real-projective-plane))",
              "private-extension(right-order-integers)",
              "private-extension(open-extension(right-order-integers))",
              "product(private-extension(open-extension(right-order-integers)),unit-interval)",
              "product(fortissimo-graph,binary-prefix)")
# Products needed on faces where an H-space summand would change the sign.
# Use the pointed version when a closed slice is needed to reflect extent
# or when the first factor has doubled points.
SIGN_FACTORS = (
    "open-extension(countable-bouquet-of-circles)", "open-extension(saturated-rational-grid)",
    "incidence-fan", "indiscrete-supercontinuum", "product(rooted-fork,unit-interval)",
    "private-extension(incidence-fan)", "closed-extension(stone-cech-naturals)",
    "open-extension(countable-metric-hedgehog)", "open-extension(countable-power-circle)",
    "open-extension(closed-long-ray)", "scott-leaves", "wedge-cylinder",
    "open-extension(product(circle-plus-discrete-power-set-reals,unit-interval))",
    "private-extension(closed-extension(opc-discrete-naturals))",
    "private-extension(dyadic-circle-chain)", "open-extension(shared-fortissimo-interval)",
    "closed-infinite-broom", "closed-half-plane",
    "product(private-extension(open-extension(right-order-integers)),unit-interval)",
    "open-extension(product(long-circle,unit-interval))", "twin-cones",
    "five-point-diamond-with-leaf-times-indiscrete-pair",
    "doubled-star", "private-extension(branched-integer-spine)",
)
ADDITIONAL += tuple(f"product({x},marked-sign-triples)" for x in SIGN_FACTORS) + (
    "product(double-ray,pointed-sign-triples)", "product(paired-fan-wings,pointed-sign-triples)",
    "product(nonzero-sign-triples,unit-interval)",
    "product(nonzero-sign-triples,private-extension(indiscrete-pair))",
)
# On aspherical faces the Higman complex forces failure of the H-space
# property while keeping trivial first homology.
ADDITIONAL += tuple(f"product({x},higman-four-block-complex)" for x in (
    "product(rooted-fork,unit-interval)", "paired-fan-wings", "private-extension(four-point-y-poset)",
    "open-extension(product(circle-plus-discrete-power-set-reals,unit-interval))",
    "five-point-diamond-with-leaf-times-indiscrete-pair",
    "product(private-extension(open-extension(right-order-integers)),unit-interval)",
    "circle-tower", "private-extension(circle-tower)", "closed-extension(stone-cech-naturals)",
    "closed-infinite-broom", "double-ray", "doubled-star", "open-extension(closed-long-ray)",
    "open-extension(countable-bouquet-of-circles)", "open-extension(countable-metric-hedgehog)",
    "open-extension(countable-power-circle)", "open-extension(saturated-rational-grid)",
    "open-extension(shared-fortissimo-interval)", "private-extension(upper-signs)",
    "private-extension(zigzag-of-circles)",
    "product(scott-leaves,indiscrete-pair)", "wedge-cylinder",
))
# The finite Higman order has distinct multiplicities. On these faces the
# extra control of homeomorphisms matters as well as the homology isomorphism.
ADDITIONAL += tuple(f"product({x},marked-higman-order)" for x in (
    "antipodal-sequences-with-cocountable-point", "closed-extension(stone-cech-naturals)",
    "double-ray", "indiscrete-supercontinuum", "open-extension(closed-long-ray)",
    "open-extension(countable-bouquet-of-circles)", "open-extension(shared-fortissimo-interval)",
    "open-extension(product(circle-plus-discrete-power-set-reals,unit-interval))",
    "private-extension(branched-integer-spine)", "private-extension(zigzag-of-circles)",
    "product(rooted-fork,unit-interval)",
    "product(private-extension(open-extension(right-order-integers)),unit-interval)",
))
# A single closed point keeps closed discrete subspaces in the product.
# The private leaves also give a regular open basis in the finite factor.
ADDITIONAL += tuple(f"product({x},pointed-higman-order)" for x in (
    *SIGN_FACTORS, "paired-fan-wings", "double-ray", "fortissimo-two-to-c", "rigid-tree-layer",
))
# Without a closed point the product has no nonempty closed discrete subspace.
ADDITIONAL += tuple(f"product({x},odd-higman-order)" for x in (
    "scott-leaves", "private-extension(closed-extension(opc-discrete-naturals))",
    "private-extension(branched-integer-spine)", "real-line",
))
ADDITIONAL += tuple(f"private-extension({x})" for x in (
    "block-alternating-labels", "circle-tower", "eventual-permutation-labels", "eventual-signs",
    "marked-higman-order", "partial-alternating-labels", "repeated-signs", "shift-labels",
    "stage-shift-labels", "upper-signs", "zigzag-of-circles", "step-dyadic-labels",
    "eventual-dyadic-labels", "numbered-dyadic-labels", "step-dyadic-tip",
    "rigid-square", "rigid-countable-bouquet", "rigid-punctured-plane",
    "rigid-fan-earring-extension", "rigid-antipodal",
)) + ("product(private-extension(antipodal-sequences-with-cocountable-point),indiscrete-pair)",)
# Each first summand is rationally acyclic. The second has Euler characteristic
# minus one and is connected, so the torsion group sum law applies.
ADDITIONAL += tuple(f"sum({x},two-pole-three-point-discrete)" for x in (
    "open-extension(hg-sum-471a61c5ee)", "closed-extension(hg-sum-0753e9e332)",
    "opposite-ordinal-product", "chain-hedgehog", "projective-plane-face-order",
    "private-extension(rigid-square)",
))
CHAIN_ACYCLIC = ("real-projective-plane", "icosahedral-ray", "mixed-complex-ray", "twin-cones",
                 "earring-torus")
# The chain extension of a separable Hausdorff space or a countable T0 space is
# rigid and keeps the homotopy type. The rationally acyclic inputs also give
# Euler characteristic zero after adding the five-point space.
ADDITIONAL += tuple(f"chain-extension({x})" for x in (
    *CHAIN_ACYCLIC, "countable-power-circle", "aspherical-higman-chain",
)) + tuple(f"sum(chain-extension({x}),two-pole-three-point-discrete)" for x in CHAIN_ACYCLIC) + (
    "private-extension(chain-extension(coded-cylinder-space))",
)
# Rigid contractible Alexandrov spaces that are not weakly Lindelof.
ADDITIONAL += ("omega-one-chain-star", "large-chain-star",
               "sum(omega-one-chain-star,two-pole-three-point-discrete)",
               "sum(large-chain-star,two-pole-three-point-discrete)")
# Four-level orders of finite sets with four orbits, and rigid trees of finite sets, with the
# sums and products that keep the homeomorphism group torsion.
ADDITIONAL += (
    "finite-subset-upper-sets",
    "large-finite-subset-upper-sets",
    "omega-one-finite-set-tree",
    "large-finite-set-tree",
    "product(large-finite-subset-upper-sets,pointed-higman-order)",
    "sum(finite-subset-upper-sets,incidence-abelian-torsion-plus-van-mill-boolean-group)",
    "sum(large-finite-set-tree,discrete-three)",
    "sum(finite-subset-upper-sets,incidence-fan)",
    "sum(finite-subset-upper-sets,rigid-tree-layer)",
    "sum(omega-one-finite-set-tree,rigid-countable-bouquet)",
    "product(finite-subset-upper-sets,indiscrete-four)",
    "sum(omega-one-finite-set-tree,opposite-ordinal-product)",
    "sum(finite-subset-upper-sets,antipodal-sign-triples)",
    "sum(omega-one-finite-set-tree,two-pole-three-point-discrete)",
    "sum(finite-subset-upper-sets,finite-subset-order)",
    "sum(large-finite-subset-upper-sets,periodic-incidence-sum)",
    "sum(omega-one-finite-set-tree,antipodal-sign-triples)",
    "sum(omega-one-finite-set-tree,asymmetric-suspension-of-hg-sum-53b027cfc4)",
    "sum(omega-one-finite-set-tree,cofinite-point-rigid-square)",
    "sum(omega-one-finite-set-tree,nested-interval)",
    "sum(finite-subset-upper-sets,asymmetric-suspension-of-t2-torsion-non-compact-open-space)",
    "sum(finite-subset-upper-sets,opposite-ordinal-product)",
    "sum(omega-one-finite-set-tree,open-extension-rigid-tree-layer)",
    "product(omega-one-finite-set-tree,discrete-three)",
)
# Sums and products of earlier spaces which fill further assignments of four properties.
ADDITIONAL += (
    "sum(antipodal-sign-triples,large-rigid-tree-2-to-2-to-c)",
    "sum(antipodal-sign-triples,large-rigid-tree-2-to-c)",
    "sum(asymmetric-suspension-of-hg-sum-53b027cfc4,boolean-incidence-sum)",
    "sum(asymmetric-suspension-of-hg-sum-53b027cfc4,large-rigid-tree-2-to-2-to-c)",
    "sum(closed-extension-of-two-copies-of-van-mill-boolean-group,two-pole-three-point-discrete)",
    "sum(closed-extension-rigid-tree-layer,two-pole-three-point-discrete)",
    "sum(five-point-diamond-with-leaf-times-indiscrete-pair,two-pole-three-point-discrete)",
    "sum(large-rigid-tree-2-to-2-to-c,paired-plane)",
    "sum(paired-plane,rigid-cardinal-tree)",
    "product(projective-plane-face-order,pseudocircle-times-indiscrete-pair)",
)
# The 84-point Higman order is rigid and not an H-space. Its product with a T1
# space keeps the homeomorphism group of the second factor.
ADDITIONAL += tuple(f"product(acyclic-higman-order,{x})" for x in (
    "nonseparable-rigid-cw-complex", "t2-torsion-non-compact-open-space", "rigid-dowker",
    "rigid-rational-sequence-space", "incidence-boolean", "hg-sum-84acc75699",
    "open-rigid-dendrite", "sum(one-point-space,rigid-square-bouquet)", "boolean-incidence-sum",
))
# Distinct multiplicities allow any T0 first factor with a torsion homeomorphism
# group. Use the pointed version where extent has to pass to the product.
ADDITIONAL += tuple(f"product({x},odd-higman-order)" for x in (
    "open-extension(hg-sum-471a61c5ee-plus-large-rigid-dyadic-continuum)",
    "closed-extension(incidence-fan)", "private-extension(rigid-punctured-plane)",
    "sum(torsion-homeo-non-compact-open-space,rigid-square-bouquet)", "omega-one-top-noetherian",
    "sum(private-extension(rigid-countable-bouquet),rigid-square-bouquet)",
    "two-copies-of-large-rigid-dyadic-continuum",
    "sum(open-extension(hg-sum-471a61c5ee),two-pole-three-point-discrete)",
    "sum(closed-extension(incidence-abelian-torsion-plus-van-mill-boolean-group),rigid-square-bouquet)",
    "circle-extension(tagged-rational-fan)", "rigid-ordered-tree",
    "private-extension(rigid-square)", "upper-ray-private", "punctured-rigid-square-sum",
    "right-order-reverse-naturals", "sum(antipodal-sign-triples,rigid-square-bouquet)",
    "rigid-frame-pair", "hg-sum-8c6948ef01", "rigid-slots-two-plus-e-prime",
    "rigid-rational-sequence-space", "t2-torsion-non-compact-open-space",
    "closed-extension-of-van-mill-boolean-group", "private-extension(rigid-antipodal)",
    "sum(marked-block-tree,rigid-square-bouquet)", "private-extension(rigid-fan-earring-extension)",
    "sum(chain-hedgehog,two-pole-three-point-discrete)",
    "sum(opposite-ordinal-product,two-pole-three-point-discrete)",
    "sum(private-extension(rigid-square),two-pole-three-point-discrete)",
    "opposite-ordinal-product", "rigid-dowker", "torsion-homeo-non-compact-open-space",
))
ADDITIONAL += tuple(f"product({x},pointed-higman-order)" for x in (
    "closed-extension(large-rigid-tree-2-to-2-to-c)",
    "sum(closed-extension(hg-sum-0753e9e332),two-pole-three-point-discrete)",
    "large-rigid-tree-2-to-c",
))
# A finite model of the three-sphere makes the Euler characteristic of a product
# vanish and keeps the homotopy conditions in low degrees. Distinct odd
# multiplicities again give a torsion homeomorphism group.
ADDITIONAL += tuple(f"product({x},odd-three-sphere-model)" for x in (
    "two-copies-of-closed-extension-of-van-mill-boolean-group",
    "two-copies-of-closed-extension-rigid-tree-layer", "two-open-rigid-dendrites",
    "chain-extension(closed-topologists-sine-curve-times-real-line)",
    "open-extension(hg-sum-0753e9e332)", "open-extension(incidence-boolean)",
    "open-extension(large-rigid-dyadic-continuum)", "open-extension(nonseparable-rigid-cw-complex)",
    "open-extension(rigid-slots-two-plus-n-plus-e-prime)",
    "private-extension(right-order-reverse-naturals)",
    "asymmetric-suspension(chain-extension(mixed-complex-ray))",
    "closed-extension(open-extension(torsion-homeo-non-compact-open-space))",
    "private-extension(chain-extension(aspherical-higman-chain))",
    "private-extension(chain-extension(small-alternating-labels))",
    "sum(open-extension(incidence-fan),antipodal-sign-triples)",
    "sum(open-extension(tagged-rational-fan),rigid-real-power)",
    "sum(open-extension-rigid-tree-layer,chain-extension(higman-ray))",
    "sum(open-extension-rigid-tree-layer,private-extension(opposite-ordinal-product))",
    "private-extension(sum(rigid-compact-comb-attachment,open-extension(tagged-rational-fan)))",
    "sum(open-extension(rigid-ordered-tree),private-extension(antipodal-sign-triples))",
    "sum(open-extension(t2-torsion-non-compact-open-double-plus-rigid-continuum-cube),private-extension(antipodal-sign-triples))",
    "sum(private-extension(rigid-real-power),private-extension(opposite-ordinal-product))",
))
# The remaining recipes fill four-property rows with a torsion homeomorphism
# group. They were chosen greedily from sums, products and extensions.
ADDITIONAL += tuple(f"product({x},odd-higman-order)" for x in (
    "chain-extension(closed-topologists-sine-curve)",
    "private-extension(incidence-abelian-torsion-plus-van-mill-boolean-group)",
    "private-extension(chain-extension(small-induced-labels))",
    "sum(private-extension(chain-extension(icosahedral-ray-cross-circle)),private-extension(chain-extension(product(twin-cones,circle-cross-real-projective-plane))))",
))
ADDITIONAL += tuple(f"product({x},pointed-higman-order)" for x in (
    "rigid-tree-naturals-continuum-power",
))
ADDITIONAL += (
    "sum(kannan-rajagopalan-hart,rigid-real-power)", "sum(nested-interval,rigid-block-tree)",
    "sum(opposite-ordinal-product,marker-tree-cut-rigid)",
    "sum(rigid-countable-bouquet,pseudocircle)",
    "sum(chain-extension(icosahedral-ray-cross-circle),indiscrete-four)",
    "sum(chain-hedgehog,open-extension(hg-sum-0450f3767a))",
    "sum(closed-extension-of-van-mill-boolean-group,private-extension(van-mill-boolean-group))",
    "sum(cofinite-point-kannan-rajagopalan-hart,chain-extension(rp3-stick))",
    "sum(incidence-boolean,open-extension(hg-sum-0753e9e332))",
    "sum(incidence-boolean,private-extension(van-mill-boolean-group))",
    "sum(nonseparable-rigid-cw-complex-component,private-extension(antipodal-sign-triples))",
    "sum(nonseparable-rigid-cw-complex-component,private-extension(incidence-boolean))",
    "sum(nonseparable-rigid-cw-complex-component,private-extension(left-ray-omega-one))",
    "sum(open-extension(incidence-fan),chain-hedgehog)",
    "sum(open-extension(incidence-fan),kannan-rajagopalan-hart)",
    "sum(open-extension(incidence-fan),opposite-ordinal-product)",
    "sum(open-extension-rigid-tree-layer,private-extension(incidence-boolean))",
    "sum(opposite-ordinal-product,chain-extension(rp3-stick))",
    "sum(private-extension(rigid-square),cofinite-point-kannan-rajagopalan-hart)",
    "sum(private-extension(rigid-square),left-ray-omega-one)",
    "sum(chain-extension(dyadic-telescope),product(rigid-compact-comb-attachment,odd-three-sphere-model))",
    "sum(chain-extension(mixed-complex-ray-cross-three-sphere),product(upper-set-supercontinuum-ordinal,odd-three-sphere-model))",
    "sum(chain-extension(pinched-circle),product(open-extension-rigid-tree-layer,odd-three-sphere-model))",
    "sum(chain-extension(pinched-circle),product(opposite-ordinal-product,odd-three-sphere-model))",
    "sum(chain-extension(rp3-stick),closed-extension(hg-sum-0753e9e332))",
    "sum(closed-extension(incidence-fan),private-extension(van-mill-boolean-group))",
    "sum(open-extension(finite-subset-order),private-extension(van-mill-boolean-group))",
    "sum(open-extension(incidence-fan),closed-extension(hg-sum-0753e9e332))",
    "sum(open-extension(t2-torsion-non-compact-open-double-plus-large-rigid-dyadic-continuum),private-extension(opposite-ordinal-product))",
    "sum(private-extension(incidence-boolean),open-extension(t2-torsion-non-compact-open-space))",
    "sum(private-extension(left-ray-omega-one),private-extension(antipodal-sign-triples))",
    "sum(private-extension(rigid-countable-bouquet),private-extension(left-ray-omega-one))",
    "sum(private-extension(rigid-square),open-extension(hg-sum-0753e9e332))",
    "sum(private-extension(van-mill-boolean-group),private-extension(antipodal-sign-triples))",
    "sum(chain-extension(dyadic-telescope),chain-extension(product(twin-cones,circle)))",
    "sum(chain-extension(mixed-complex-ray-cross-three-sphere),product(closed-extension(marked-block-tree),pointed-three-sphere-model))",
    "sum(chain-extension(mixed-complex-ray-cross-three-sphere),product(open-extension(hg-sum-2a47ebeabe),odd-three-sphere-model))",
    "sum(chain-extension(mixed-complex-ray-cross-three-sphere),product(open-extension(incidence-fan),odd-three-sphere-model))",
    "sum(chain-extension(pinched-circle),product(closed-extension(hg-sum-0753e9e332),pointed-three-sphere-model))",
    "sum(chain-extension(pinched-circle),product(open-extension(incidence-fan),odd-three-sphere-model))",
    "sum(chain-extension(product(twin-cones,circle)),product(open-extension-rigid-tree-layer,odd-three-sphere-model))",
    "sum(chain-extension(product(twin-cones,circle)),product(opposite-ordinal-product,odd-three-sphere-model))",
    "sum(private-extension(chain-extension(mixed-complex-ray-cross-three-sphere)),chain-extension(pinched-circle))",
    "sum(private-extension(chain-extension(moore-ray-cross-three-sphere)),product(open-extension-rigid-tree-layer,odd-three-sphere-model))",
    "sum(private-extension(open-extension(incidence-fan)),private-extension(opposite-ordinal-product))",
    "sum(product(chain-extension(twin-cones),odd-three-sphere-model),product(omega-one-top-noetherian,odd-three-sphere-model))",
    "sum(product(closed-extension(hg-sum-0753e9e332),pointed-three-sphere-model),product(open-extension-rigid-tree-layer,odd-three-sphere-model))",
    "sum(product(open-extension(incidence-fan),odd-three-sphere-model),product(open-extension-rigid-tree-layer,odd-three-sphere-model))",
    "sum(product(open-extension(incidence-fan),odd-three-sphere-model),product(opposite-ordinal-product,odd-three-sphere-model))",
    "sum(product(opposite-ordinal-product,odd-three-sphere-model),product(private-extension(chain-hedgehog),odd-three-sphere-model))",
    "sum(chain-extension(product(twin-cones,circle)),product(open-extension(incidence-fan),odd-three-sphere-model))",
    "sum(private-extension(chain-extension(icosahedral-ray-cross-circle)),product(closed-extension(hg-sum-0753e9e332),pointed-three-sphere-model))",
    "sum(private-extension(chain-extension(icosahedral-ray-cross-circle)),product(open-extension(hg-sum-59096b9f18),odd-three-sphere-model))",
    "sum(private-extension(open-extension(incidence-fan)),private-extension(chain-extension(rp3-stick)))",
    "sum(product(chain-extension(twin-cones),odd-three-sphere-model),product(closed-extension(hg-sum-0753e9e332),pointed-three-sphere-model))",
    "sum(product(closed-extension(incidence-fan),odd-three-sphere-model),product(closed-extension(large-rigid-tree-2-to-c),pointed-three-sphere-model))",
    "sum(product(open-extension(hg-sum-2a47ebeabe),odd-three-sphere-model),product(open-extension(incidence-fan),odd-three-sphere-model))",
)
ADDITIONAL += (
    "asymmetric-suspension(asymmetric-suspension-of-van-mill-boolean-group)",
    "chain-extension(moore-ray)", "private-extension(boolean-incidence-sum)",
    "private-extension(large-rigid-tree-2-to-c)",
    "private-extension(pseudocircle-times-indiscrete-pair)", "private-extension(rigid-block-tree)",
    "product(acyclic-higman-order,large-rigid-tree-2-to-c)",
    "chain-extension(countable-power(circle-times-naturals))",
    "chain-extension(product(aspherical-higman-chain,descending-comb))",
    "closed-extension(open-extension(hg-sum-0450f3767a))",
    "private-extension(closed-extension(hg-sum-84acc75699))",
    "private-extension(sum(rigid-fan-earring-extension,rigid-non-coherent))",
    "private-extension(chain-extension(sum(reals-continuum-power,circle-cross-real-projective-plane)))",
    "private-extension(sum(open-extension(hg-sum-471a61c5ee),two-pole-three-point-discrete))",
)
# Partners selected from missing rows of the first two layers.
EXTRA = (("product", "circle"), ("product", "figure-eight"),
         ("sum", "balogh-dowker"), ("sum", "circle-cross-real-projective-plane"),
         ("product", "indiscrete-pair"), ("product", "circle-cross-real-projective-plane"),
         ("product", "countable-metric-hedgehog"), ("sum", "cocountable-aleph-one"))


def sum_bounds(engine):
    """Bound two supplier languages, independently of any starting coordinates."""
    bounds = {}
    for name, (properties, rows) in relaxed_matrices(engine).items():
        cube, nodes, complete = Pool(properties, rows).grow(restarts=8, swaps=60)
        assert complete
        bounds[name] = {
            "inputs": len(rows), "columns": len(properties), "nodes": nodes,
            "relaxed_dimension": len(cube.properties),
            "upper_dimension": len(cube.properties) + int(name == "ordinary"),
        }
    return bounds


def catalogue(engine, props, seeds, recipes):
    laws = sum_laws(engine, props)
    sources = list(suppliers(engine, expanded=True, extra=EXTRA))
    sources.extend(additional_suppliers(engine, [*ADDITIONAL, *recipes]))
    pools = []
    # Keep the repeated product available when using only the compact-open
    # law. The other group laws require finite clopens on every summand.
    variants = [((), None)]
    if COMPACT_OPEN in props:
        variants.append(((COMPACT_OPEN,), REPEAT))
    groups = tuple(p for p in CLOPEN_AXES if p in props)
    if set(groups) - {COMPACT_OPEN}:
        variants.append((groups, None))
    for axes, repeat in variants:
        for marked, euler, signed in ((False, False, False), (True, False, False),
                                      (True, True, False), (True, True, True)):
            if marked and not euler and HFPP not in props:
                continue
            if euler and EULER not in props:
                continue
            usable = {p: b for p, b in laws.items()
                      if not marked or engine.content.properties[p].lean_invariant}
            usable.update({p: True for p in axes
                           if not marked or engine.content.properties[p].lean_invariant})
            if euler:
                both = correction_laws(engine, usable, signed=signed)
                # SumCoordinates.Fits permits arbitrary correction signs
                # inside the requested set of changes. Keep these extra
                # columns for individual rows only. A separate summand
                # must still witness each requested change.
                if one_sided := usable.keys() - both.keys():
                    rows, labels = matrix(engine, usable, marked=True, expanded=True,
                                          repeat=repeat, sources=sources, euler=True, signed=signed)
                    pools.append(Sums(Pool(tuple(usable), rows, marked=True), labels, usable,
                                      euler=True, must_change=frozenset(one_sided), signed=signed))
                if set(axes) - {COMPACT_OPEN} and "finitely-many-orbits" not in both:
                    # If all extra coordinates disappeared, the compact-open
                    # pool already allows all these finite-clopen summands.
                    continue
                usable = both
            if usable:
                rows, labels = matrix(engine, usable, marked=marked, expanded=True,
                                      repeat=repeat, sources=sources,
                                      euler=euler, signed=signed)
                pools.append(Sums(Pool(tuple(usable), rows, marked=marked), labels, usable,
                                  euler=euler, signed=signed))
    direct = [(name, r) for name, r, _ in sources]
    direct.extend(_inputs(engine, ["empty-space"]).items())
    direct.extend((n, r) for n, r, _ in additional_suppliers(engine, [REPEAT]))
    return Witnesses(props, direct, seeds, pools)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sum-bounds", action="store_true", help="only bound the supplier pools")
    parser.add_argument("--catalogue-bound", action="store_true", help="also bound mixed row witnesses")
    parser.add_argument("--euler-maxima", action="store_true",
                        help="list all ties in the Euler-zero catalogue bound and check their witnesses")
    parser.add_argument("--extend-maxima", action="store_true",
                        help="grow all verified Euler ties by one axis across the search vocabulary")
    parser.add_argument("--extension-faces", type=int, metavar="N",
                        help="test every face through size N involving a pending addition")
    parser.add_argument("--addition", action="append",
                        help="limit the extra face tests to this property (repeatable)")
    parser.add_argument("--euler-layer", type=int, metavar="N",
                        help="grow the full marked Euler layer of size N, retaining old changes")
    parser.add_argument("--layer-joins", action="store_true",
                        help="check pairs of extensions retaining the same marker and old changes")
    parser.add_argument("--triple-bound", type=int, metavar="CONFLICTS",
                        help="propagate witnessed pairs and cap decisions at this many conflicts each")
    parser.add_argument("--bound-rows", type=int, default=0, metavar="N",
                        help="add N necessary row tests to the triple bound (constant signs first)")
    parser.add_argument("--within", nargs="+", help="restrict the property universe")
    parser.add_argument("--first", nargs="+", default=[], help="order branches without requiring axes")
    parser.add_argument("--seed", type=Path, action="append", default=[], help="extra cube to replay")
    parser.add_argument("--no-seeds", action="store_true",
                        help="start from the empty cube without replaying existing certificates")
    parser.add_argument("--greedy", type=int, default=0, metavar="RESTARTS",
                        help="run constructive walks in each pool before branching")
    parser.add_argument("--supplier", action="append", default=[], help="extra nonempty recipe")
    parser.add_argument("--defer", type=Path, help="JSON list of signed rows with reasons")
    parser.add_argument("--state", type=Path, help="resume and save a local checkpoint")
    parser.add_argument("--steps", type=int, default=1000, help="additional children to try")
    parser.add_argument("--limit", type=int, default=10, help="enumerate rows through this dimension")
    parser.add_argument("--samples", type=int, default=16)
    args = parser.parse_args()
    if args.no_seeds and (args.seed or args.sum_bounds):
        parser.error("--no-seeds cannot be combined with --seed or --sum-bounds")
    if args.euler_maxima and (not args.catalogue_bound or args.sum_bounds):
        parser.error("--euler-maxima requires --catalogue-bound and a growth search")
    if args.extend_maxima and not args.euler_maxima:
        parser.error("--extend-maxima requires --euler-maxima")
    if args.extension_faces is not None and (not args.extend_maxima or args.extension_faces < 1):
        parser.error("--extension-faces needs --extend-maxima and a positive size")
    if args.addition and args.extension_faces is None:
        parser.error("--addition requires --extension-faces")
    if args.euler_layer is not None and (args.euler_layer < 3 or args.sum_bounds):
        parser.error("--euler-layer needs a growth search and at least three axes")
    if args.layer_joins and args.euler_layer is None:
        parser.error("--layer-joins requires --euler-layer")
    if args.greedy < 0 or (args.greedy and args.sum_bounds):
        parser.error("--greedy needs a positive budget and a growth search")
    if args.bound_rows < 0 or (args.bound_rows and args.triple_bound is None):
        parser.error("--bound-rows requires --triple-bound and a nonnegative count")
    c = load_content(study_manifests=False)
    if c.problems:
        raise ValueError(c.problems)
    theory = extract_theory_cnf(c)
    theory = replace(theory, zfc_clauses=irredundant_prefix(theory.zfc_clauses))
    with OperatorEngine(c, theory) as engine:
        if args.sum_bounds:
            if (args.within or args.first or args.seed or args.supplier or args.defer or args.state
                    or args.catalogue_bound or args.triple_bound is not None):
                parser.error("the supplier bound is always over all counted properties")
            print(json.dumps({"sum_bounds": sum_bounds(engine)}, indent=2))
            return
        certificates = {}
        paths = [] if args.no_seeds else [*sorted(DIRECTORY.glob("*.json")), *args.seed]
        for path in paths:
            label = str(path.relative_to(DIRECTORY)) if path.is_relative_to(DIRECTORY) else str(path)
            certificates[label] = json.loads(path.read_text())
        verified = replay_many(engine, certificates.values())
        seeds = {label: sorted(axes) for label, axes in zip(certificates, verified, strict=True)}
    universe = args.within or sorted(c.counted_properties)
    if not set(args.addition or ()) <= set(universe):
        parser.error("unknown or out-of-scope addition")
    if not set(args.first) <= set(universe) <= theory.var.keys():
        parser.error("unknown or out-of-scope axis")
    start = max(seeds.values(), key=lambda axes: len(set(axes).intersection(universe)), default=())
    props = tuple(dict.fromkeys(p for p in [*args.first, *start, *universe] if p in universe))
    # Keep learned clauses from replay out of the partial propagation used
    # in the supplier index. They can depend on the order of assumptions.
    with OperatorEngine(c, theory) as engine:
        w = catalogue(engine, props, seeds, args.supplier)
    deferred = json.loads(args.defer.read_text()) if args.defer else []
    with Frontier(theory, contexts(c, theory)) as sat:
        search = Growth(w, sat, deferred=deferred, samples=args.samples, limit=args.limit)
        resumed = bool(args.state and args.state.exists() and search.resume(args.state))
        if not resumed:
            search.pairs()
        if args.greedy:
            search.greedy(args.greedy)
        if args.triple_bound is not None:
            search.strengthen(args.triple_bound, rows=args.bound_rows)
        search.advance(args.steps)
        extra = {}
        if args.catalogue_bound:
            extra["catalogue"] = w.catalogue_bound(extensions=sat if args.euler_maxima else None)
        if args.extend_maxima:
            ties = extra["catalogue"].get("euler_zero_face", {}).get("relaxed_maxima", ())
            switches = [p for p in (HFPP, EULER) if p in search.bit]
            parents = []
            for axes in ties:
                cube = (*axes, *switches)
                if w.compressed(cube) is None:
                    continue
                mask = 0
                for p in cube:
                    mask |= search.bit[p]
                    if search.require(mask) is not None:
                        raise ValueError("a verified sum contradicts a previous decision")
                parents.append(mask)
            extra["extensions"] = search.extend(parents, through=args.extension_faces,
                                                 additions=args.addition)
        if args.euler_layer is not None:
            pools = [s for s in w.sums if s.euler and not s.must_change]
            if not pools or not {EULER, HFPP} <= search.bit.keys():
                parser.error("--euler-layer needs both switches and a two-sided Euler pool")
            pool = max(pools, key=lambda s: len(s.laws))
            extra["layer"] = search.euler_layer(pool, args.euler_layer, pairs=args.layer_joins)
            extra["layer"]["corrections"] = "signed" if pool.signed else "suspensions"
        if args.state:
            search.save(args.state)
        report = {"resumed": resumed, **search.report(), **extra}
        print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
