/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Additive

/-!
# The quotient of a continuum by the blocks `T({x})` of a continuous Jones function

Let `X` be a compact Hausdorff continuum for which Jones's set function `T` is continuous on the
Vietoris hyperspace `2^X`. The sets `T({x})` then partition `X` (`JonesTCont.jonesT_singleton_eq`
and `JonesTCont.mem_jonesT_singleton_comm`). Let `q : X → Q` be a quotient map whose fibres are
these blocks, i.e. `q x = q y ↔ y ∈ T({x})`. This file proves:

* `JonesTCont.isOpenMap_of_isQuotientMap` and `JonesTCont.isClosedMap_of_isQuotientMap`: `q` is
  open and closed (the decomposition is continuous);
* `JonesTCont.t2Space_of_isQuotientMap`: `Q` is Hausdorff;
* `JonesTCont.locallyConnectedSpace_of_isQuotientMap`: `Q` is locally connected;
* `jonesSetoid`: the equivalence relation `y ∈ T({x})`, used to build such a quotient.

For metric continua this is Theorem 3.7 of J. Camargo and C. Uzcátegui, *Continuity of the Jones'
set function T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in
full. The paper works with metric continua; nothing here uses metrizability. The paper states
without further argument that continuity of `T` on singletons makes the decomposition continuous;
here openness and closedness of `q` are derived from the openness of the saturation of an open set
(`JonesTCont.isOpen_singleton_inter`) and the closedness of the saturation of a closed set
(`JonesTCont.isClosed_jonesSat`). The Hausdorff property of the quotient is proved here from the
normality of `X`. The paper takes local connectedness of the quotient from S. Macías, *A
decomposition theorem for a class of continua for which the set function T is continuous*,
Colloq. Math. 109 (2007) 163–170, Theorem 3.4, which was not obtained. The argument here is our
own: for a closed saturated set `C` missing `p`, the inclusion `T(C) ⊆ ⋃ c ∈ C, T({c})` gives a
subcontinuum `K` with `p` in its interior and `K` missing `C`; the image of `K` is a connected set
containing the open set `q(interior K)`, so components of open subsets of `Q` are open. That
inclusion is `JonesTCont.jonesT_subset_jonesSat`, proved by our own argument in
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Additive`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]

/-- The equivalence relation `x ~ y ↔ y ∈ T({x})` on a continuum with continuous `T`. -/
def jonesSetoid (h : JonesTCont X) : Setoid X where
  r x y := y ∈ jonesT ({x} : Set X)
  iseqv :=
    { refl := fun x => subset_jonesT _ rfl
      symm := fun hxy => h.mem_jonesT_singleton_comm.1 hxy
      trans := fun {x y z} hxy hyz => by
        rwa [← h.jonesT_singleton_eq hxy] }

namespace JonesTCont

variable {Q : Type*} [TopologicalSpace Q] {q : X → Q}

omit [TopologicalSpace Q] in
/-- The preimage of the image of `A` under a quotient map with fibres `T({x})` is the saturation
`jonesSat A`. -/
theorem preimage_image_eq_jonesSat (h : JonesTCont X)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) (A : Set X) :
    q ⁻¹' (q '' A) = jonesSat A := by
  ext y
  rw [h.mem_jonesSat_iff]
  constructor
  · rintro ⟨a, haA, hay⟩
    exact ⟨a, haA, (hfib a y).1 hay⟩
  · rintro ⟨a, haA, hya⟩
    exact ⟨a, haA, (hfib a y).2 hya⟩

/-- A quotient map with fibres `T({x})` is open. -/
theorem isOpenMap_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : IsOpenMap q := by
  intro U hU
  rw [← hq.isCoinducing.isOpen_preimage, preimage_image_eq_jonesSat h hfib]
  exact h.isOpen_singleton_inter hU

/-- A quotient map with fibres `T({x})` is closed. -/
theorem isClosedMap_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : IsClosedMap q := by
  intro C hC
  rw [← hq.isCoinducing.isClosed_preimage, preimage_image_eq_jonesSat h hfib]
  exact h.isClosed_jonesSat hC

/-- The quotient by the blocks `T({x})` is Hausdorff. -/
theorem t2Space_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : T2Space Q := by
  have hcl := isClosedMap_of_isQuotientMap h hq hfib
  refine ⟨fun u v huv => ?_⟩
  obtain ⟨a, rfl⟩ := hq.surjective u
  obtain ⟨b, rfl⟩ := hq.surjective v
  have hab : b ∉ jonesT ({a} : Set X) := fun hb => huv ((hfib a b).2 hb)
  obtain ⟨U₁, U₂, hU₁, hU₂, hT₁, hT₂, hU⟩ := normal_separation (isClosed_jonesT _)
    (isClosed_jonesT _) (h.disjoint_jonesT_singleton hab)
  -- a point of `X` whose image lies in `(q '' U₁ᶜ)ᶜ` lies in `U₁`
  have key : ∀ {U : Set X} {x : X}, q x ∈ (q '' Uᶜ)ᶜ → x ∈ U := fun {U x} hx => by
    by_contra hxU
    exact hx ⟨x, hxU, rfl⟩
  have mem : ∀ {U : Set X} {x : X}, jonesT ({x} : Set X) ⊆ U → q x ∈ (q '' Uᶜ)ᶜ :=
    fun {U x} hxU ⟨y, hyU, hyx⟩ => hyU (hxU ((hfib x y).1 hyx.symm))
  refine ⟨(q '' U₁ᶜ)ᶜ, (q '' U₂ᶜ)ᶜ, (hcl _ hU₁.isClosed_compl).isOpen_compl,
    (hcl _ hU₂.isClosed_compl).isOpen_compl, mem hT₁, mem hT₂, ?_⟩
  rw [Set.disjoint_left]
  intro z hz₁ hz₂
  obtain ⟨x, rfl⟩ := hq.surjective z
  exact Set.disjoint_left.1 hU (key hz₁) (key hz₂)

/-- The quotient by the blocks `T({x})` is locally connected. -/
theorem locallyConnectedSpace_of_isQuotientMap (h : JonesTCont X) (hq : IsQuotientMap q)
    (hfib : ∀ x y : X, q x = q y ↔ y ∈ jonesT ({x} : Set X)) : LocallyConnectedSpace Q := by
  have hop := isOpenMap_of_isQuotientMap h hq hfib
  rw [locallyConnectedSpace_iff_connectedComponentIn_open]
  intro F hF z₀ _
  rw [isOpen_iff_mem_nhds]
  intro z hz
  rw [connectedComponentIn_eq hz]
  have hzF : z ∈ F := connectedComponentIn_subset F z₀ hz
  obtain ⟨p, rfl⟩ := hq.surjective z
  -- the closed saturated set `C = X \ q⁻¹ F` misses `T({p})`, hence `p ∉ T(C)`
  have hC : IsClosed (q ⁻¹' F)ᶜ := (hF.preimage hq.continuous).isClosed_compl
  have hpC : p ∉ jonesT (q ⁻¹' F)ᶜ := by
    intro hp
    obtain ⟨c, hcC, hpc⟩ := h.mem_jonesSat_iff.1 (h.jonesT_subset_jonesSat hC hp)
    exact hcC (show q c ∈ F from ((hfib c p).2 hpc).symm ▸ hzF)
  obtain ⟨K, hKc, hKn, hpK, hKC⟩ := notMem_jonesT.1 hpC
  have hKF : K ⊆ q ⁻¹' F := fun k hk => by_contra fun hkF => Set.disjoint_left.1 hKC hk hkF
  have hqK : q '' K ⊆ connectedComponentIn F (q p) :=
    (hKn.isPreconnected.image q hq.continuous.continuousOn).subset_connectedComponentIn
      ⟨p, interior_subset hpK, rfl⟩ (image_subset_iff.2 hKF)
  exact Filter.mem_of_superset (hop.image_mem_nhds (isOpen_interior.mem_nhds hpK))
    ((image_mono interior_subset).trans hqK)

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous
