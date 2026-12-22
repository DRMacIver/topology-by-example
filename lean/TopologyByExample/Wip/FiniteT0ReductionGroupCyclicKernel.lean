/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01

/-!
# Nonabelian images of two presentations with a cyclic quotient

The images are affine permutation groups. The first acts on the field of 29 elements, and
the second acts on a four-dimensional vector space over the field of two elements. Their
translations are obtained from the abelianizations of the kernels of maps onto a cyclic
group of order seven.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

/-- The presentation obtained from the 65-point candidate `e2fa22ca`. -/
def cyclicKernel29 : Pres :=
  ⟨2, [[0, 2, 0, 3, 3, 0, 0], [3, 0, 2, 2, 1, 2, 1]]⟩

/-- The packed images of the affine maps `x ↦ 7x` and `x ↦ 23x + 1` modulo 29. -/
def cyclicKernel29Rep : PermRep where
  deg := 29
  width := 5
  fwd := [ofChunks [12227479298370091232, 3999835872302830281, 92064],
    ofChunks [824347357115468545, 2469003532468345109, 30415]]
  bwd := [ofChunks [12054687086190057248, 1497172503900444812, 17458],
    ofChunks [3762291162911203333, 2392222141785083318, 42963]]

theorem cyclicKernel29Rep_check : cyclicKernel29Rep.check cyclicKernel29 = true :=
  by decide +kernel

/-- The two generators of the presentation for `e2fa22ca` do not commute. -/
theorem cyclicKernel29_not_commute :
    cyclicKernel29.elem [0] * cyclicKernel29.elem [2] ≠
      cyclicKernel29.elem [2] * cyclicKernel29.elem [0] :=
  PermRep.not_commute cyclicKernel29Rep_check (i := 0) (by decide) (by decide +kernel)

/-- The presentation obtained from the 77-point candidate `3742e6af`. -/
def cyclicKernel16 : Pres :=
  ⟨2, [[0, 0, 0, 2, 0, 3, 3, 3], [2, 2, 2, 1, 3, 0, 0, 0, 0]]⟩

/-- The packed images of `v ↦ T v` and `v ↦ T² v + v₀`, where `T` cyclically shifts the
vectors represented by `[13, 7, 14, 1, 2, 4, 8]` in binary coordinates. -/
def cyclicKernel16Rep : PermRep where
  deg := 16
  width := 4
  fwd := [3563959180381938720, 13778590345484834205]
  bwd := [10918614066138378720, 16791662512455408180]

theorem cyclicKernel16Rep_check : cyclicKernel16Rep.check cyclicKernel16 = true :=
  by decide +kernel

/-- The two generators of the presentation for `3742e6af` do not commute. -/
theorem cyclicKernel16_not_commute :
    cyclicKernel16.elem [0] * cyclicKernel16.elem [2] ≠
      cyclicKernel16.elem [2] * cyclicKernel16.elem [0] :=
  PermRep.not_commute cyclicKernel16Rep_check (i := 0) (by decide) (by decide +kernel)

/-- The affine action for `3742e6af` with integer translation weights. -/
def cyclicKernel16Cover : CoverWeight where
  rep := cyclicKernel16Rep
  weights := [[0, 0, 0, 0, 0, 1, -1, 0, 0, 1, -1, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 1, 0]]

/-- The group of the presentation for `3742e6af` is infinite. -/
theorem cyclicKernel16_infinite : Infinite cyclicKernel16.Group :=
  CoverWeight.infinite_of_checkInfinite (C := cyclicKernel16Cover)
    (i := 0) (w := [3, 0, 3, 0, 3, 3]) (by decide +kernel)

assert_standard_axioms cyclicKernel29_not_commute
assert_standard_axioms cyclicKernel16_not_commute
assert_standard_axioms cyclicKernel16_infinite

end TopologyByExample.GroupCert
