/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Instances.Discrete
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# A hereditarily Lindelöf refinement of the Cantor topology of weight above `𝔠`

Let `κ` be the least cardinal with `𝔠 < 2 ^ κ`, so that `κ ≤ 𝔠` and `2 ^ λ ≤ 𝔠` for every
`λ < κ`. The binary tree of height `κ` (the binary strings indexed by initial segments
`[0, w]` of a well-order of type `κ`) then has at most `𝔠` nodes, so it injects into the Cantor
space. Refine the induced topology by declaring open the complement of the set of nodes of each of
the `2 ^ κ` branches.

Distinct branches meet in an initial segment of each, so on one branch every basic open set
traces a set of the form `C ∩ [w, κ)` with `C` open in the Cantor topology. Choosing, for each
member of a countable base of the Cantor space, the least such `w` shows that each branch is
hereditarily Lindelöf; choosing one basic set for each base member leaves uncovered only points of
countably many branches, so the whole space is hereditarily Lindelöf. It is Hausdorff and totally
disconnected because it refines a subspace of the Cantor space. Finally, in a hereditarily
Lindelöf space every open set is a countable union of members of any base, so a base of size at
most `𝔠` would give at most `𝔠` open sets, whereas the `2 ^ κ > 𝔠` branch complements are
distinct open sets.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CantorBranchRefinement

/-- The least cardinal `κ` with `𝔠 < 2 ^ κ`. -/
def kappa : Cardinal.{0} := sInf {c : Cardinal.{0} | 𝔠 < 2 ^ c}

theorem continuum_lt_two_pow_kappa : 𝔠 < 2 ^ kappa :=
  csInf_mem (s := {c : Cardinal.{0} | 𝔠 < 2 ^ c}) ⟨𝔠, cantor 𝔠⟩

theorem two_pow_le_of_lt_kappa {c : Cardinal.{0}} (h : c < kappa) : 2 ^ c ≤ 𝔠 :=
  not_lt.1 fun h' ↦ notMem_of_lt_csInf' h h'

theorem kappa_le_continuum : kappa ≤ 𝔠 :=
  csInf_le' (s := {c : Cardinal.{0} | 𝔠 < 2 ^ c}) (cantor 𝔠)

theorem aleph0_le_kappa : ℵ₀ ≤ kappa := by
  by_contra h
  have h2 : 2 ^ kappa < ℵ₀ := power_lt_aleph0 (by simp) (not_le.1 h)
  exact (h2.trans aleph0_lt_continuum).not_gt continuum_lt_two_pow_kappa

/-- The levels of the tree: a well-order of type `kappa`. -/
abbrev W : Type := kappa.ord.ToType

theorem mk_W : #W = kappa := mk_ord_toType kappa

theorem mk_Iic_lt (w : W) : #(Iic w) < kappa := by
  have h1 : #(Iio w) < kappa := by
    have := Cardinal.mk_Iio_lt w (by rw [mk_W, Ordinal.type_toType])
    rwa [mk_W] at this
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt
    (add_lt_of_lt aleph0_le_kappa h1 (one_lt_aleph0.trans_le aleph0_le_kappa))

/-- A node of the binary tree of height `kappa`: a level and a binary string on the levels up to
it, recorded as a function on all levels that vanishes beyond the level. -/
@[ext] structure Node where
  /-- The level of the node. -/
  len : W
  /-- The bits of the node, `false` beyond its level. -/
  bits : W → Bool
  /-- The bits vanish beyond the level. -/
  bits_eq : ∀ v, len < v → bits v = false

theorem mk_node_le : #Node ≤ 𝔠 := by
  have hfib (w : W) : #(Node.len ⁻¹' {w}) ≤ 𝔠 := by
    refine (mk_le_of_injective
      (f := fun p : (Node.len ⁻¹' {w}) ↦ fun v : Iic w ↦ p.val.bits v) ?_).trans ?_
    · intro p q h
      have hp : p.val.len = w := p.property
      have hq : q.val.len = w := q.property
      refine Subtype.ext (Node.ext (hp.trans hq.symm) (funext fun v ↦ ?_))
      by_cases hv : v ≤ w
      · exact congrFun h ⟨v, hv⟩
      · rw [p.val.bits_eq v (by rw [hp]; exact lt_of_not_ge hv),
          q.val.bits_eq v (by rw [hq]; exact lt_of_not_ge hv)]
    · have : #(Iic w → Bool) = 2 ^ #(Iic w) := by simp
      rw [this]
      exact two_pow_le_of_lt_kappa (mk_Iic_lt w)
  calc #Node ≤ #W * 𝔠 := mk_le_mk_mul_of_mk_preimage_le Node.len hfib
    _ ≤ 𝔠 * 𝔠 := by rw [mk_W]; exact mul_le_mul' kappa_le_continuum le_rfl
    _ = 𝔠 := continuum_mul_self

/-- The node of the branch `b` at level `w`. -/
def node (b : W → Bool) (w : W) : Node where
  len := w
  bits v := if v ≤ w then b v else false
  bits_eq v hv := by simp [not_le.2 hv]

/-- The set of nodes of the branch `b`. -/
def br (b : W → Bool) : Set Node := range (node b)

theorem node_eq_node {b c : W → Bool} {w w' : W} (h : node b w = node c w') :
    w = w' ∧ ∀ v ≤ w, b v = c v := by
  have hl : w = w' := congrArg Node.len h
  subst hl
  refine ⟨rfl, fun v hv ↦ ?_⟩
  have := congrFun (congrArg Node.bits h) v
  simpa [node, hv] using this

theorem node_mem_br_of_le {b d : W → Bool} {w v : W} (h : node b w ∈ br d) (hv : v ≤ w) :
    node b v ∈ br d := by
  obtain ⟨w', hw'⟩ := h
  obtain ⟨rfl, hbd⟩ := node_eq_node hw'
  refine ⟨v, Node.ext rfl (funext fun u ↦ ?_)⟩
  by_cases hu : u ≤ v
  · simp [node, hu, hbd u (hu.trans hv)]
  · simp [node, hu]

theorem br_injective : Function.Injective br := fun b d h ↦ funext fun w ↦ by
  have : node b w ∈ br d := h ▸ mem_range_self w
  obtain ⟨w', hw'⟩ := this
  obtain ⟨rfl, hdb⟩ := node_eq_node hw'
  exact (hdb w' le_rfl).symm

/-- The Cantor space. -/
abbrev Cantor : Type := ℕ → Bool

theorem exists_embedding : Nonempty (Node ↪ Cantor) := by
  rw [← Cardinal.le_def]
  have : #Cantor = 𝔠 := by simp [Cantor]
  rw [this]
  exact mk_node_le

/-- A fixed injection of the tree into the Cantor space. -/
def emb : Node ↪ Cantor := exists_embedding.some

/-- The union of the node sets of finitely many branches. -/
def out (F : Finset (W → Bool)) : Set Node := ⋃ b ∈ F, br b

theorem mem_out {x : Node} {F : Finset (W → Bool)} : x ∈ out F ↔ ∃ b ∈ F, x ∈ br b := by
  simp [out]

/-- A basic open set: the trace of a set of the Cantor space with finitely many branches
removed. -/
def basic (c : Set Cantor) (F : Finset (W → Bool)) : Set Node := emb ⁻¹' c \ out F

/-- A set of nodes is open if each of its points has a basic neighbourhood inside it, built from
the countable base of the Cantor space. -/
def IsOpenNode (V : Set Node) : Prop :=
  ∀ x ∈ V, ∃ c ∈ countableBasis Cantor, ∃ F : Finset (W → Bool), x ∈ basic c F ∧ basic c F ⊆ V

theorem exists_basis_mem (x : Node) : ∃ c ∈ countableBasis Cantor, emb x ∈ c := by
  obtain ⟨c, hc, hxc, -⟩ := (isBasis_countableBasis Cantor).exists_subset_of_mem_open
    (mem_univ (emb x)) isOpen_univ
  exact ⟨c, hc, hxc⟩

instance : TopologicalSpace Node where
  IsOpen := IsOpenNode
  isOpen_univ x _ := by
    obtain ⟨c, hc, hxc⟩ := exists_basis_mem x
    exact ⟨c, hc, ∅, ⟨hxc, by simp [mem_out]⟩, subset_univ _⟩
  isOpen_inter V V' hV hV' x hx := by
    classical
    obtain ⟨c, hc, F, hxF, hF⟩ := hV x hx.1
    obtain ⟨c', hc', F', hxF', hF'⟩ := hV' x hx.2
    obtain ⟨c'', hc'', hx'', hsub⟩ := (isBasis_countableBasis Cantor).exists_subset_of_mem_open
      (show emb x ∈ c ∩ c' from ⟨hxF.1, hxF'.1⟩)
      (((isBasis_countableBasis Cantor).isOpen hc).inter
        ((isBasis_countableBasis Cantor).isOpen hc'))
    have hsplit (y : Node) (hy : y ∉ out (F ∪ F')) : y ∉ out F ∧ y ∉ out F' := by
      simp only [mem_out, Finset.mem_union, not_exists, not_and] at hy ⊢
      exact ⟨fun b hb ↦ hy b (Or.inl hb), fun b hb ↦ hy b (Or.inr hb)⟩
    refine ⟨c'', hc'', F ∪ F', ⟨hx'', ?_⟩, fun y hy ↦
      ⟨hF ⟨(hsub hy.1).1, (hsplit y hy.2).1⟩, hF' ⟨(hsub hy.1).2, (hsplit y hy.2).2⟩⟩⟩
    simp only [mem_out, Finset.mem_union, not_exists, not_and]
    intro b hb
    rcases hb with hb | hb
    · exact fun h ↦ hxF.2 (mem_out.2 ⟨b, hb, h⟩)
    · exact fun h ↦ hxF'.2 (mem_out.2 ⟨b, hb, h⟩)
  isOpen_sUnion S hS x hx := by
    obtain ⟨V, hVS, hxV⟩ := hx
    obtain ⟨c, hc, F, hxF, hsub⟩ := hS V hVS x hxV
    exact ⟨c, hc, F, hxF, hsub.trans (subset_sUnion_of_mem hVS)⟩

theorem isOpen_iff {V : Set Node} : IsOpen V ↔ IsOpenNode V := Iff.rfl

theorem continuous_emb : Continuous emb := by
  refine continuous_def.2 fun O hO x hx ↦ ?_
  obtain ⟨c, hc, hxc, hcO⟩ := (isBasis_countableBasis Cantor).exists_subset_of_mem_open hx hO
  exact ⟨c, hc, ∅, ⟨hxc, by simp [mem_out]⟩, fun y hy ↦ hcO hy.1⟩

instance : T2Space Node := T2Space.of_injective_continuous emb.injective continuous_emb

instance : TotallyDisconnectedSpace Node where
  isTotallyDisconnected_univ S _ hS := by
    have h := (hS.image emb continuous_emb.continuousOn)
    have hsub : (emb '' S).Subsingleton :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) h
    exact (emb.injective.subsingleton_image_iff).1 hsub

/-- On one branch, countably many members of an open family cover all the branch points covered
by the family. -/
theorem exists_countable_of_branch (b : W → Bool) {ι : Type*} (U : ι → Set Node)
    (hU : ∀ i, IsOpen (U i)) :
    ∃ r : Set ι, r.Countable ∧ ∀ i w, node b w ∈ U i → node b w ∈ ⋃ j ∈ r, U j := by
  classical
  let S : countableBasis Cantor → Set W :=
    fun c ↦ {w | ∃ i F, node b w ∈ basic c F ∧ basic c F ⊆ U i}
  have key (c : countableBasis Cantor) :
      ∃ r : Set ι, r.Countable ∧ ∀ w ∈ S c, node b w ∈ ⋃ j ∈ r, U j := by
    by_cases hne : (S c).Nonempty
    · obtain ⟨i, F, hx, hsub⟩ : WellFoundedLT.min (S c) hne ∈ S c :=
        WellFounded.min_mem _ _ _
      refine ⟨{i}, countable_singleton i, fun w hw ↦ mem_biUnion (mem_singleton i) (hsub ⟨?_, ?_⟩)⟩
      · obtain ⟨i', F', hx', -⟩ := hw
        exact hx'.1
      · intro hw'
        obtain ⟨d, hd, hwd⟩ := mem_out.1 hw'
        exact hx.2 (mem_out.2 ⟨d, hd, node_mem_br_of_le hwd (WellFoundedLT.min_le hw)⟩)
    · exact ⟨∅, countable_empty, fun w hw ↦ (hne ⟨w, hw⟩).elim⟩
  choose r hr hcov using key
  have : Countable (countableBasis Cantor) := (countable_countableBasis Cantor).to_subtype
  refine ⟨⋃ c, r c, countable_iUnion hr, fun i w hw ↦ ?_⟩
  obtain ⟨c, hc, F, hxF, hsub⟩ := hU i _ hw
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hcov ⟨c, hc⟩ w ⟨i, F, hxF, hsub⟩)
  exact mem_iUnion₂.2 ⟨j, mem_iUnion.2 ⟨_, hj⟩, hxj⟩

/-- Every family of open sets has a countable subfamily with the same union. -/
theorem exists_countable {ι : Type*} (U : ι → Set Node) (hU : ∀ i, IsOpen (U i)) :
    ∃ r : Set ι, r.Countable ∧ ⋃ i, U i ⊆ ⋃ j ∈ r, U j := by
  classical
  have pick (c : countableBasis Cantor) : ∃ r : Set ι, r.Countable ∧
      ∃ G : Finset (W → Bool), ∀ i F, basic c F ⊆ U i →
        ∀ x ∈ basic c F, x ∈ ⋃ j ∈ r, U j ∨ x ∈ out G := by
    by_cases h : ∃ i F, basic c F ⊆ U i
    · obtain ⟨i, F, h⟩ := h
      refine ⟨{i}, countable_singleton i, F, fun _ _ _ x hx ↦ ?_⟩
      by_cases hxF : x ∈ out F
      · exact Or.inr hxF
      · exact Or.inl (mem_biUnion (mem_singleton i) (h ⟨hx.1, hxF⟩))
    · simp only [not_exists] at h
      exact ⟨∅, countable_empty, ∅, fun i F hF ↦ absurd hF (h i F)⟩
  choose r hr G hG using pick
  choose rb hrb hcov using fun b : W → Bool ↦ exists_countable_of_branch b U hU
  have : Countable (countableBasis Cantor) := (countable_countableBasis Cantor).to_subtype
  let B : Set (W → Bool) := ⋃ c, (G c : Set (W → Bool))
  have hB : B.Countable := countable_iUnion fun c ↦ (G c).countable_toSet
  refine ⟨(⋃ c, r c) ∪ ⋃ b ∈ B, rb b, (countable_iUnion hr).union (hB.biUnion fun b _ ↦ hrb b),
    fun x hx ↦ ?_⟩
  obtain ⟨i, hxi⟩ := mem_iUnion.1 hx
  obtain ⟨c, hc, F, hxF, hsub⟩ := hU i x hxi
  rcases hG ⟨c, hc⟩ i F hsub x hxF with h | h
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 h
    exact mem_iUnion₂.2 ⟨j, Or.inl (mem_iUnion.2 ⟨_, hj⟩), hxj⟩
  · obtain ⟨d, hd, w, rfl⟩ := mem_out.1 h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hcov d i w hxi)
    exact mem_iUnion₂.2 ⟨j, Or.inr (mem_biUnion (mem_iUnion.2 ⟨_, hd⟩) hj), hxj⟩

instance : HereditarilyLindelofSpace Node where
  isHereditarilyLindelof_univ _ _ := isLindelof_of_countable_subcover fun U hU hs ↦ by
    obtain ⟨r, hr, hsub⟩ := exists_countable U hU
    exact ⟨r, hr, hs.trans hsub⟩

theorem isOpen_compl_br (b : W → Bool) : IsOpen (br b)ᶜ := fun x hx ↦ by
  obtain ⟨c, hc, hxc⟩ := exists_basis_mem x
  refine ⟨c, hc, {b}, ⟨hxc, fun h ↦ ?_⟩, fun y hy hyb ↦ hy.2 (mem_out.2 ⟨b, by simp, hyb⟩)⟩
  obtain ⟨d, hd, hxd⟩ := mem_out.1 h
  rw [Finset.mem_singleton] at hd
  exact hx (hd ▸ hxd)

/-- The tree does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Node := by
  rintro ⟨B, hB, hcard⟩
  have rep (b : W → Bool) :
      ∃ r : Set B, r.Countable ∧ (br b)ᶜ = ⋃ s ∈ r, (s : Set Node) := by
    obtain ⟨r, hr, hsub⟩ := exists_countable
      (fun s : {s : B // (s : Set Node) ⊆ (br b)ᶜ} ↦ (s.val : Set Node))
      (fun s ↦ hB.isOpen s.val.property)
    refine ⟨Subtype.val '' r, hr.image _, subset_antisymm ?_ ?_⟩
    · intro x hx
      obtain ⟨s, hsB, hxs, hs⟩ := hB.exists_subset_of_mem_open hx (isOpen_compl_br b)
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hsub (mem_iUnion.2 ⟨⟨⟨s, hsB⟩, hs⟩, hxs⟩))
      exact mem_iUnion₂.2 ⟨j.val, mem_image_of_mem _ hj, hxj⟩
    · intro x hx
      obtain ⟨s, ⟨j, -, rfl⟩, hxs⟩ := mem_iUnion₂.1 hx
      exact j.property hxs
  choose R hR hRe using rep
  have hinj : Function.Injective fun b : W → Bool ↦
      (⟨R b, (hR b).le_aleph0⟩ : {t : Set B // #t ≤ ℵ₀}) := by
    intro b d h
    have h' : R b = R d := congrArg Subtype.val h
    apply br_injective
    rw [← compl_inj_iff, hRe b, hRe d, h']
  have hle := (mk_le_of_injective hinj).trans (mk_bounded_set_le B ℵ₀)
  have h2 : #(W → Bool) = 2 ^ kappa := by rw [← mk_W]; simp
  rw [h2] at hle
  have h3 : max #B ℵ₀ ^ ℵ₀ ≤ 𝔠 := by
    calc max #B ℵ₀ ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le hcard aleph0_le_continuum)
      _ = 𝔠 := continuum_power_aleph0
  exact (hle.trans h3).not_gt continuum_lt_two_pow_kappa

end TopologyByExample.CantorBranchRefinement
