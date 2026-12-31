/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Topology.Order.LowerUpperTopology
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.GolombFan
public import TopologyByExample.Spaces.LeafBundle008
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Tactic.TypeStar

/-!
# Left rays, Fortissimo points, cofinite extensions and half-lines

We study the singular Toronto space and the Golomb fan, then construct five spaces.

1. `LeftRayTwoToC`: initial ordinal `2^𝔠` with the left-ray topology.
2. `DoublePointedFortissimo`: `ω₁ ⊕ Bool` with isolated `ω₁` points and
   cocountable neighbourhoods at both limit points.
3. `CofiniteNatTwoSphere`: `S² ⊕ ℕ` with cofinite tails in `ℕ` attached to
   every open set.
4. `NatPlusSupercontinuumCofinite`: `ℕ ⊕ Set (Set ℝ)` with open sets either
   subsets of `ℕ` or cofinite on `ℕ`.
5. `HalfLineCountableOrigins`: `(0, ∞) ⊕ ℕ` with half-line charts at each of
   countably many origins.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample

/-! ### Part 1: Singular Toronto spaces and the Golomb fan -/

namespace SingularToronto

/-- `SingularToronto.Space` is not a Baire space: it is the countable union of its closed
nowhere dense layers. -/
theorem not_baireSpace : ¬ BaireSpace Space := by
  intro _
  have hlarge : ℵ₀ < κ := aleph0_lt_aleph.mpr Ordinal.omega0_pos
  have hlayer_lt : ∀ n : ℕ, #(Layer n) < κ := fun n ↦ by
    rw [Layer, mk_ord_toType]
    exact aleph.strictMono (Ordinal.lt_omega0.mpr ⟨n, rfl⟩)
  have hclosed : ∀ S : Set Space, #S < κ → IsClosed S := fun S h ↦
    isOpen_compl_iff.mp fun _ ↦ by rwa [compl_compl]
  have hd : ∀ n : ℕ, Dense (range (inc n))ᶜ := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    by_contra hdis
    have hsub : U ⊆ range (inc n) := fun x hx ↦ by
      by_contra hnot
      exact hdis ⟨x, hx, hnot⟩
    have hcompl_lt : #(Uᶜ : Set Space) < κ := hUo hUne
    have hrange_lt : #(range (inc n) : Set Space) < κ :=
      mk_range_le.trans_lt (hlayer_lt n)
    have hU_lt : #U < κ := (mk_le_mk_of_subset hsub).trans_lt hrange_lt
    have huniv_lt : #(Set.univ : Set Space) < κ := by
      have : (Set.univ : Set Space) = U ∪ Uᶜ := (union_compl_self U).symm
      rw [this]
      exact (mk_union_le _ _).trans_lt (add_lt_of_lt hlarge.le hU_lt hcompl_lt)
    rw [mk_univ, size] at huniv_lt
    exact lt_irrefl κ huniv_lt
  have ho : ∀ n : ℕ, IsOpen (range (inc n))ᶜ := fun n ↦
    (hclosed _ (mk_range_le.trans_lt (hlayer_lt n))).isOpen_compl
  obtain ⟨⟨n, y⟩, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact (mem_iInter.mp hx n) ⟨y, rfl⟩

end SingularToronto

namespace GolombFan

/-- The Golomb fan fails the `α₄` amalgamation property at the apex. -/
theorem not_alphaFour : ¬ Alpha.Space .four Space := by
  classical
  intro h
  let pt : ℕ → ℕ → Space := fun i j ↦ Space.old (inhabited_cell (Nat.pair i j)).choose
  have hpt_cell : ∀ i j, (inhabited_cell (Nat.pair i j)).choose ∈ cell (Nat.pair i j) :=
    fun i j ↦ (inhabited_cell (Nat.pair i j)).choose_spec
  have hpt_inj : ∀ i, Function.Injective (pt i) := fun i j₁ j₂ he ↦ by
    have hEq := Space.old.inj he
    have hp := unique_piece (hpt_cell i j₁).1 (hEq ▸ (hpt_cell i j₂).1)
    exact (Nat.pair_eq_pair.mp hp).2
  let s : ℕ → Set Space := fun i ↦ range (pt i)
  have hconv : ∀ i : ℕ, Alpha.Converges Space.apex (s i) := fun i U hU ↦ by
    obtain ⟨V, hVU, hVo, haV⟩ := mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hVo.2 haV i)
    refine ((Finset.range N).finite_toSet.image (pt i)).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hjU⟩
    refine ⟨j, ?_, rfl⟩
    by_contra hge
    have hNle : N ≤ j := by
      simp only [Finset.mem_coe, Finset.mem_range, not_lt] at hge
      exact hge
    exact hjU (hVU (hN j hNle (hpt_cell i j)))
  obtain ⟨A, _, _, _, hAconv, hAcap⟩ := h.out Space.apex s
    (fun i ↦ ⟨countable_range _, Set.infinite_range_of_injective (hpt_inj i), hconv i⟩)
    (by simp)
  have hinf : {i : ℕ | (s i ∩ A).Nonempty}.Infinite := hAcap
  have hex : ∀ i : ℕ, (s i ∩ A).Nonempty → ∃ j, pt i j ∈ A := fun i ⟨_, ⟨j, rfl⟩, hzA⟩ ↦
    ⟨j, hzA⟩
  let f : ℕ → ℕ := fun i ↦ if hi : (s i ∩ A).Nonempty then (hex i hi).choose else 0
  have hf_mem : ∀ i ∈ {i : ℕ | (s i ∩ A).Nonempty}, pt i (f i) ∈ A := fun i hi ↦ by
    have hi' : (s i ∩ A).Nonempty := hi
    dsimp only [f]
    rw [dite_eq_left hi']
    exact (hex i hi').choose_spec
  let S : Set ℕ := (range fun i ↦ Nat.pair i (f i))ᶜ
  have ho : IsOpen (basic S) := by
    refine open_basic fun i ↦ (eventually_gt_atTop (f i)).mono ?_
    rintro j hj ⟨k, he⟩
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    exact lt_irrefl _ hj
  have hfin : (A \ basic S).Finite := hAconv (basic S) (ho.mem_nhds (mem_insert _ _))
  have hsub : (fun i ↦ pt i (f i)) '' {i : ℕ | (s i ∩ A).Nonempty} ⊆ A \ basic S := by
    rintro _ ⟨i, hi, rfl⟩
    refine ⟨hf_mem i hi, fun hmem ↦ ?_⟩
    have hm : (inhabited_cell (Nat.pair i (f i))).choose ∈ Space.old ⁻¹' basic S := hmem
    rw [trace_basic] at hm
    obtain ⟨n, hn, hp1, _⟩ := hm
    exact hn ⟨i, unique_piece (hpt_cell i (f i)).1 hp1⟩
  have hinj_diag : Function.Injective (fun i ↦ pt i (f i)) := fun i₁ i₂ he ↦ by
    have hEq := Space.old.inj he
    have hp := unique_piece (hpt_cell i₁ (f i₁)).1 (hEq ▸ (hpt_cell i₂ (f i₂)).1)
    exact (Nat.pair_eq_pair.mp hp).1
  exact (hinf.image hinj_diag.injOn) (hfin.subset hsub)

end GolombFan

/-! ### Part 2: Five reusable elementary spaces -/

/-! #### 2.1. Left ray topology on `2^𝔠` -/

/-- The initial ordinal of cardinality `2^𝔠`. -/
abbrev OmegaTwoToC : Type := (Cardinal.ord (2 ^ Cardinal.continuum : Cardinal.{0})).ToType

/-- The initial ordinal of cardinality `2^𝔠` with the left-ray (lower-set) topology. -/
def LeftRayTwoToC : Type := WithLowerSet OmegaTwoToC

namespace LeftRayTwoToC

noncomputable instance : LinearOrder LeftRayTwoToC :=
  inferInstanceAs (LinearOrder OmegaTwoToC)

instance : WellFoundedLT LeftRayTwoToC :=
  inferInstanceAs (WellFoundedLT OmegaTwoToC)

instance : TopologicalSpace LeftRayTwoToC :=
  inferInstanceAs (TopologicalSpace (WithLowerSet OmegaTwoToC))

instance : Topology.IsLowerSet LeftRayTwoToC := ⟨rfl⟩

/-- `LeftRayTwoToC` is nontrivial. -/
theorem nontrivial : Nontrivial LeftRayTwoToC := by
  have hlt : (1 : Cardinal.{0}) < 2 ^ Cardinal.continuum := by
    calc (1 : Cardinal.{0}) < 2 := by norm_num
      _ = (2 : Cardinal.{0}) ^ (1 : Cardinal.{0}) := by simp
      _ ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum :=
          Cardinal.power_le_power_left (by norm_num : (2 : Cardinal.{0}) ≠ 0)
            (Cardinal.one_le_aleph0.trans aleph0_le_continuum)
  have hcard : #LeftRayTwoToC = 2 ^ Cardinal.continuum := mk_ord_toType _
  exact Cardinal.one_lt_iff_nontrivial.mp (hcard ▸ hlt)

/-- `LeftRayTwoToC` is nonempty. -/
instance : Nonempty LeftRayTwoToC := nontrivial.to_nonempty

/-- `LeftRayTwoToC` has cardinality `2^𝔠`. -/
theorem cardinality : #LeftRayTwoToC = 2 ^ Cardinal.continuum :=
  mk_ord_toType _

/-- `LeftRayTwoToC` is `T₀`. -/
theorem t0Space : T0Space LeftRayTwoToC := by
  refine ⟨fun a b h ↦ ?_⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hmem := (inseparable_iff_forall_isOpen.mp h) (Iic a)
      (Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic a))
    exact not_le_of_gt hlt (hmem.mp (le_refl a))
  · have hmem := (inseparable_iff_forall_isOpen.mp h) (Iic b)
      (Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic b))
    exact not_le_of_gt hgt (hmem.mpr (le_refl b))

/-- `LeftRayTwoToC` is Alexandrov-discrete. -/
theorem alexandrovDiscrete : AlexandrovDiscrete LeftRayTwoToC := by
  refine ⟨fun S hS ↦ ?_⟩
  rw [Topology.IsLowerSet.isOpen_iff_isLowerSet]
  intro a b hab ha
  exact mem_sInter.mpr fun U hU ↦
    (Topology.IsLowerSet.isOpen_iff_isLowerSet.mp (hS U hU)) hab (mem_sInter.mp ha U hU)

/-- `LeftRayTwoToC` is not `T₁`. -/
theorem not_t1Space : ¬ T1Space LeftRayTwoToC := by
  intro _
  obtain ⟨a, b, hab⟩ := nontrivial.exists_pair_ne
  rcases lt_or_gt_of_ne hab with h | h
  · have hb : b ∈ ({a} : Set LeftRayTwoToC)ᶜ := ne_of_gt h
    have hlow := Topology.IsLowerSet.isOpen_iff_isLowerSet.mp
      (isClosed_singleton (x := a)).isOpen_compl
    exact hlow h.le hb rfl
  · have ha : a ∈ ({b} : Set LeftRayTwoToC)ᶜ := ne_of_gt h
    have hlow := Topology.IsLowerSet.isOpen_iff_isLowerSet.mp
      (isClosed_singleton (x := b)).isOpen_compl
    exact hlow h.le ha rfl

/-- `LeftRayTwoToC` is hyperconnected (preirreducible). -/
theorem preirreducibleSpace : PreirreducibleSpace LeftRayTwoToC := by
  refine ⟨fun U V hUo hVo ⟨a, _, haU⟩ ⟨b, _, hbV⟩ ↦ ?_⟩
  have hUlow := Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hUo
  have hVlow := Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hVo
  exact ⟨min a b, trivial, hUlow (min_le_left a b) haU, hVlow (min_le_right a b) hbV⟩

/-- Every open set contains the least element, so `LeftRayTwoToC` is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace LeftRayTwoToC := by
  constructor
  intro s
  cases s.eq_empty_or_nonempty with
  | inl he =>
    subst he
    exact ⟨∅, countable_empty, fun ⟨_, h⟩ ↦ h.elim⟩
  | inr hne =>
    let m : LeftRayTwoToC := wellFounded_lt.min s hne
    have hm_mem : m ∈ s := wellFounded_lt.min_mem s hne
    have hm : ∀ y ∈ s, m ≤ y := fun y hy ↦
      le_of_not_gt fun hlt ↦ WellFounded.not_lt_min (wellFounded_lt (α := LeftRayTwoToC)) s hy hlt
    refine ⟨{⟨m, hm_mem⟩}, countable_singleton _, ?_⟩
    intro ⟨x, hx⟩
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hUo
    have hxW : x ∈ W := by
      have : (⟨x, hx⟩ : s) ∈ Subtype.val ⁻¹' W := hWeq ▸ hxU
      exact this
    have hmW : m ∈ W := (Topology.IsLowerSet.isOpen_iff_isLowerSet.mp hWo) (hm x hx) hxW
    exact ⟨⟨m, hm_mem⟩, by
      have : (⟨m, hm_mem⟩ : s) ∈ Subtype.val ⁻¹' W := hmW
      exact hWeq ▸ this, rfl⟩

/-- `LeftRayTwoToC` is rigid, hence fails `nontrivial-point-stabilizers`. -/
theorem not_nontrivial_point_stabilizers :
    ¬ ∀ x : LeftRayTwoToC,
      ∃ e : LeftRayTwoToC ≃ₜ LeftRayTwoToC, e x = x ∧ e ≠ Homeomorph.refl _ := by
  have hmono : ∀ e : LeftRayTwoToC ≃ₜ LeftRayTwoToC, ∀ a b : LeftRayTwoToC, a ≤ b → e a ≤ e b := by
    intro e a b hab
    by_contra hlt
    push Not at hlt
    have hlow := Topology.IsLowerSet.isOpen_iff_isLowerSet.mp
      ((Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic (e b))).preimage e.continuous)
    have hb : b ∈ e ⁻¹' Iic (e b) := le_refl (e b)
    exact not_le_of_gt hlt (hlow hab hb)
  have hrigid : ∀ e : LeftRayTwoToC ≃ₜ LeftRayTwoToC, e = Homeomorph.refl LeftRayTwoToC := by
    intro e
    ext a
    induction a using WellFoundedLT.induction with
    | ind x ih =>
      have h1 : e x ≤ x := by
        by_contra hgt
        push Not at hgt
        have hsymm_le : e.symm x ≤ x := by
          by_contra hgt'
          push Not at hgt'
          have := hmono e x (e.symm x) hgt'.le
          rw [Homeomorph.apply_symm_apply] at this
          exact not_le_of_gt hgt this
        have hsymm_lt : e.symm x < x := lt_of_le_of_ne hsymm_le fun heq ↦
          hgt.ne' (by simpa [heq] using e.apply_symm_apply x)
        have heq_s : e (e.symm x) = e.symm x := ih (e.symm x) hsymm_lt
        rw [Homeomorph.apply_symm_apply] at heq_s
        exact hsymm_lt.ne' heq_s
      have h2 : x ≤ e x := by
        by_contra hlt
        push Not at hlt
        exact hlt.ne (e.injective (ih (e x) hlt))
      exact le_antisymm h1 h2
  intro h
  obtain ⟨e, _, hne⟩ := h (Classical.arbitrary LeftRayTwoToC)
  exact hne (hrigid e)

end LeftRayTwoToC

/-! #### 2.2. Double-pointed Fortissimo space -/

/-- `ω₁ ⊕ Bool` with `ω₁` discrete and cocountable neighbourhoods at both points of `Bool`. -/
inductive DoublePointedFortissimo : Type
  /-- An isolated point indexed by `ω₁`. -/
  | pt (α : OmegaOne)
  /-- One of the two limit points. -/
  | lim (b : Bool)

namespace DoublePointedFortissimo

/-- A neighbourhood of either limit point omits only countably many isolated points. -/
instance : TopologicalSpace DoublePointedFortissimo where
  IsOpen U := ∀ b : Bool, lim b ∈ U → {α : OmegaOne | pt α ∉ U}.Countable
  isOpen_univ _ _ := by
    have : {α : OmegaOne | pt α ∉ (Set.univ : Set DoublePointedFortissimo)} = ∅ := by
      ext α; simp
    rw [this]; exact countable_empty
  isOpen_inter U V hU hV b hb := by
    have : {α : OmegaOne | pt α ∉ U ∩ V} =
        {α : OmegaOne | pt α ∉ U} ∪ {α : OmegaOne | pt α ∉ V} := by
      ext α; simp only [mem_ofPred_eq, mem_inter_iff, mem_union, not_and_or]
    rw [this]
    exact (hU b hb.1).union (hV b hb.2)
  isOpen_sUnion S hS b hb := by
    obtain ⟨U, hUS, hbU⟩ := mem_sUnion.mp hb
    refine (hS U hUS b hbU).mono ?_
    intro α hα hmem
    exact hα (mem_sUnion_of_mem hmem hUS)

/-- `DoublePointedFortissimo` is nonempty. -/
instance : Nonempty DoublePointedFortissimo := ⟨lim false⟩

/-- `DoublePointedFortissimo` is nontrivial. -/
theorem nontrivial : Nontrivial DoublePointedFortissimo :=
  ⟨lim false, lim true, fun h ↦ by cases h⟩

/-- Every countable subset of `DoublePointedFortissimo` is closed. -/
theorem countableSetsClosed : CountableSetsClosed DoublePointedFortissimo := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [← isOpen_compl_iff]
  intro b _
  have : {α : OmegaOne | pt α ∉ sᶜ} = pt ⁻¹' s := by ext α; simp
  rw [this]
  exact hs.preimage fun _ _ h ↦ pt.inj h

/-- `DoublePointedFortissimo` is `T₁`. -/
theorem t1Space : T1Space DoublePointedFortissimo :=
  ⟨fun x ↦ countableSetsClosed.out {x} (countable_singleton x)⟩

/-- `DoublePointedFortissimo` is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space DoublePointedFortissimo := by
  intro _
  obtain ⟨U, V, hUo, hVo, hfU, htV, hdis⟩ :=
    t2_separation (show (lim false : DoublePointedFortissimo) ≠ lim true from fun h ↦ by cases h)
  have hcU := hUo false hfU
  have hcV := hVo true htV
  have hunc : ¬ (Set.univ : Set OmegaOne).Countable := not_countable_univ (α := OmegaOne)
  have hsub : (Set.univ : Set OmegaOne) ⊆
      {α | pt α ∉ U} ∪ {α | pt α ∉ V} := fun α _ ↦ by
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact disjoint_left.mp hdis h.1 h.2
  exact hunc ((hcU.union hcV).mono hsub)

/-- `DoublePointedFortissimo` is strongly paracompact. -/
theorem stronglyParacompactSpace : StronglyParacompactSpace DoublePointedFortissimo := by
  constructor
  intro U hUo hUcov
  obtain ⟨uf, hufU, hfinf⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ (lim false))
  obtain ⟨ut, hutU, htint⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ (lim true))
  let C : Set DoublePointedFortissimo := (uf ∪ ut)ᶜ
  have hCsub : ∀ x ∈ C, ∃ α : OmegaOne, x = pt α := by
    rintro (α | b) hx
    · exact ⟨α, rfl⟩
    · cases b
      · exact (hx (Or.inl hfinf)).elim
      · exact (hx (Or.inr htint)).elim
  let V : Set (Set DoublePointedFortissimo) :=
    {uf, ut} ∪ (fun x ↦ ({x} : Set DoublePointedFortissimo)) '' C
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, fun t ht ↦ ?_⟩
  · rintro v (hv | ⟨x, hx, rfl⟩)
    · rcases mem_insert_iff.mp hv with rfl | hv'
      · exact hUo v hufU
      · rw [mem_singleton_iff.mp hv']; exact hUo ut hutU
    · obtain ⟨α, rfl⟩ := hCsub x hx
      intro b hb; cases hb
  · exact eq_univ_of_forall fun x ↦ by
      by_cases hx : x ∈ uf ∪ ut
      · rcases hx with h | h
        · exact mem_sUnion.mpr ⟨uf, Or.inl (mem_insert _ _), h⟩
        · exact mem_sUnion.mpr ⟨ut, Or.inl (mem_insert_of_mem _ rfl), h⟩
      · exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro v (hv | ⟨x, _, rfl⟩)
    · rcases mem_insert_iff.mp hv with rfl | hv'
      · exact ⟨v, hufU, subset_rfl⟩
      · rw [mem_singleton_iff.mp hv']; exact ⟨ut, hutU, subset_rfl⟩
    · obtain ⟨u, huU, hxu⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ x)
      exact ⟨u, huU, singleton_subset_iff.mpr hxu⟩
  · rcases ht with ht | ⟨x, hx, rfl⟩
    · rcases mem_insert_iff.mp ht with rfl | ht'
      · refine ((finite_singleton t).insert ut).subset ?_
        rintro v ⟨hv, y, hyv, hyuf⟩
        rcases hv with hv | ⟨z, hz, rfl⟩
        · rcases mem_insert_iff.mp hv with rfl | hv'
          · exact Or.inr rfl
          · rw [mem_singleton_iff.mp hv']; exact Or.inl rfl
        · exact (hz (Or.inl (hyv ▸ hyuf))).elim
      · rw [mem_singleton_iff.mp ht']
        refine ((finite_singleton uf).insert ut).subset ?_
        rintro v ⟨hv, y, hyv, hyut⟩
        rcases hv with hv | ⟨z, hz, rfl⟩
        · rcases mem_insert_iff.mp hv with rfl | hv'
          · exact Or.inr rfl
          · rw [mem_singleton_iff.mp hv']; exact Or.inl rfl
        · exact (hz (Or.inr (hyv ▸ hyut))).elim
    · refine (finite_singleton ({x} : Set DoublePointedFortissimo)).subset ?_
      rintro v ⟨hv, y, hyv, hyx⟩
      rcases hv with hv | ⟨z, _, rfl⟩
      · rcases mem_insert_iff.mp hv with rfl | hv'
        · exact (hx (Or.inl (hyx ▸ hyv))).elim
        · rw [mem_singleton_iff.mp hv'] at hyv
          exact (hx (Or.inr (hyx ▸ hyv))).elim
      · exact congrArg singleton (hyx.symm.trans hyv).symm

/-- `DoublePointedFortissimo` fails `connected-quasicomponents`: the two points of `Bool`
lie in the same quasicomponent but different connected components. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents DoublePointedFortissimo := by
  intro h
  have hnot_mem : lim true ∉ connectedComponent (lim false) := by
    intro ht
    have hconn : IsPreconnected (connectedComponent (lim false)) :=
      isPreconnected_connectedComponent
    let U : Set DoublePointedFortissimo := ({lim true} : Set DoublePointedFortissimo)ᶜ
    let V : Set DoublePointedFortissimo := ({lim false} : Set DoublePointedFortissimo)ᶜ
    have hUo : IsOpen U := (countableSetsClosed.out _ (countable_singleton _)).isOpen_compl
    have hVo : IsOpen V := (countableSetsClosed.out _ (countable_singleton _)).isOpen_compl
    obtain ⟨z, hzC, hzU, hzV⟩ := hconn U V hUo hVo
      (fun x _ ↦ by
        by_cases hx : x = lim true
        · exact Or.inr (by rw [hx]; exact fun h ↦ by cases h)
        · exact Or.inl hx)
      ⟨lim false, mem_connectedComponent, fun h ↦ by cases h⟩
      ⟨lim true, ht, fun h ↦ by cases h⟩
    rcases z with α | b
    · have hcl : IsClopen ({pt α} : Set DoublePointedFortissimo) :=
        ⟨countableSetsClosed.out _ (countable_singleton _), fun b hb ↦ by cases hb⟩
      have hfmem : lim false ∈ ({pt α} : Set DoublePointedFortissimo)ᶜ := fun h ↦ by cases h
      have hsub := hcl.compl.connectedComponent_subset hfmem hzC
      exact hsub rfl
    · cases b
      · exact hzV rfl
      · exact hzU rfl
  obtain ⟨C, hC, hfC, htC⟩ := h.out hnot_mem
  have hc1 := hC.2 false hfC
  have hc2 := hC.1.isOpen_compl true htC
  have hunc : ¬ (Set.univ : Set OmegaOne).Countable := not_countable_univ (α := OmegaOne)
  exact hunc ((hc1.union hc2).mono fun α _ ↦ by
    by_cases hα : pt α ∈ C
    · exact Or.inr (by simp [hα])
    · exact Or.inl hα)

end DoublePointedFortissimo

/-! #### 2.3. Two-sphere with a cofinite copy of `ℕ` -/

/-- `S² ⊕ ℕ` whose nonempty open sets are open on `S²` and cofinite on `ℕ`. -/
inductive CofiniteNatTwoSphere : Type
  /-- A point of the 2-sphere `S²`. -/
  | sphere (a : EuclSphere 2)
  /-- A point of the cofinite copy of `ℕ`. -/
  | nat (n : ℕ)

namespace CofiniteNatTwoSphere

/-- A nonempty open set is open on the sphere and omits only finitely many natural numbers. -/
instance : TopologicalSpace CofiniteNatTwoSphere where
  IsOpen U := U = ∅ ∨ (IsOpen (sphere ⁻¹' U) ∧ (nat ⁻¹' U)ᶜ.Finite)
  isOpen_univ := Or.inr ⟨isOpen_univ, by
    have : (nat ⁻¹' (Set.univ : Set CofiniteNatTwoSphere))ᶜ = ∅ := by ext m; simp
    rw [this]; exact finite_empty⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hU1, hU2⟩
    · exact Or.inl (empty_inter _)
    · rcases hV with rfl | ⟨hV1, hV2⟩
      · exact Or.inl (inter_empty _)
      · exact Or.inr ⟨hU1.inter hV1, by
          change ((nat ⁻¹' U) ∩ (nat ⁻¹' V))ᶜ.Finite
          rw [compl_inter]
          exact hU2.union hV2⟩
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, U ≠ ∅
    · obtain ⟨U, hUS, hUne⟩ := h
      obtain ⟨hU1, hU2⟩ := (hS U hUS).resolve_left hUne
      refine Or.inr ⟨?_, ?_⟩
      · rw [preimage_sUnion]
        exact isOpen_biUnion fun V hVS ↦
          (hS V hVS).elim (fun h ↦ by rw [h]; exact isOpen_empty) And.left
      · exact hU2.subset (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hUS)))
    · push Not at h
      exact Or.inl (eq_empty_iff_forall_notMem.mpr fun x ⟨U, hUS, hxU⟩ ↦ by
        rw [h U hUS] at hxU; exact hxU)

/-- `CofiniteNatTwoSphere` is nonempty. -/
instance : Nonempty CofiniteNatTwoSphere := ⟨nat 0⟩

/-- `CofiniteNatTwoSphere` is nontrivial. -/
theorem nontrivial : Nontrivial CofiniteNatTwoSphere :=
  ⟨nat 0, nat 1, fun h ↦ by cases nat.inj h⟩

/-- `CofiniteNatTwoSphere` is `T₁`. -/
theorem t1Space : T1Space CofiniteNatTwoSphere := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp (Or.inr ⟨?_, ?_⟩)⟩
  · rcases x with a | n
    · have : sphere ⁻¹' ({sphere a} : Set CofiniteNatTwoSphere)ᶜ = {a}ᶜ := by ext b; simp
      rw [this]; exact isClosed_singleton.isOpen_compl
    · have : sphere ⁻¹' ({nat n} : Set CofiniteNatTwoSphere)ᶜ = Set.univ := by ext b; simp
      rw [this]; exact isOpen_univ
  · rcases x with a | n
    · have : (nat ⁻¹' ({sphere a} : Set CofiniteNatTwoSphere)ᶜ)ᶜ = ∅ := by ext m; simp
      rw [this]; exact finite_empty
    · have : (nat ⁻¹' ({nat n} : Set CofiniteNatTwoSphere)ᶜ)ᶜ = {n} := by ext m; simp
      rw [this]; exact finite_singleton n

/-- `CofiniteNatTwoSphere` is hyperconnected (preirreducible). -/
theorem preirreducibleSpace : PreirreducibleSpace CofiniteNatTwoSphere := by
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  obtain ⟨_, hU2⟩ := hUo.resolve_left fun h ↦ by simp [h] at hUne
  obtain ⟨_, hV2⟩ := hVo.resolve_left fun h ↦ by simp [h] at hVne
  obtain ⟨n, hn⟩ := ((hU2.union hV2).infinite_compl).nonempty
  simp only [mem_compl_iff, mem_union, not_or, not_not] at hn
  exact ⟨nat n, trivial, hn.1, hn.2⟩

/-- Every hyperconnected space is extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected CofiniteNatTwoSphere := by
  refine ⟨fun U hUo ↦ ?_⟩
  cases U.eq_empty_or_nonempty with
  | inl he => rw [he, closure_empty]; exact isOpen_empty
  | inr hne =>
    have hcl : closure U = Set.univ := eq_univ_of_forall fun x ↦
      mem_closure_iff.mpr fun V hVo hxV ↦
        let ⟨z, _, hzV, hzU⟩ := preirreducibleSpace.isPreirreducible_univ V U hVo hUo
          ⟨x, trivial, hxV⟩ (hne.mono fun _ hy ↦ ⟨trivial, hy⟩)
        ⟨z, hzV, hzU⟩
    rw [hcl]; exact isOpen_univ

private def symBall (k : ℕ) : CofiniteNatTwoSphere → Set CofiniteNatTwoSphere
  | sphere a => (sphere '' Metric.ball a (1 / ((k : ℝ) + 1))) ∪ (nat '' {m : ℕ | k ≤ m})
  | nat n => {nat n} ∪ (if k ≤ n then sphere '' Set.univ else ∅) ∪ (nat '' {m : ℕ | k ≤ max n m})

private lemma cofinite_bound {U : Set CofiniteNatTwoSphere} (hU2 : (nat ⁻¹' U)ᶜ.Finite) :
    ∃ k₂ : ℕ, ∀ m : ℕ, k₂ ≤ m → nat m ∈ U := by
  by_cases hne : (nat ⁻¹' U)ᶜ.Nonempty
  · refine ⟨(hU2.toFinset.sup id) + 1, fun m hm ↦ ?_⟩
    by_contra hnot
    have hle : m ≤ hU2.toFinset.sup id := Finset.le_sup (f := id) (hU2.mem_toFinset.mpr hnot)
    omega
  · exact ⟨0, fun m _ ↦ by by_contra hnot; exact hne ⟨m, hnot⟩⟩

/-- `CofiniteNatTwoSphere` is symmetrizable. -/
theorem symmetrizable : Develop.Symmetrizable CofiniteNatTwoSphere := by
  refine ⟨⟨symBall, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro k x
    rcases x with a | n
    · exact Or.inl ⟨a, Metric.mem_ball_self (by positivity), rfl⟩
    · exact Or.inl (Or.inl rfl)
  · intro k x y hy
    rcases x with a | n <;> rcases y with b | m
    · rcases hy with ⟨c, hc, hce⟩ | ⟨_, _, h⟩
      · cases hce
        exact Or.inl ⟨a, by rw [Metric.mem_ball, dist_comm]; exact hc, rfl⟩
      · cases h
    · rcases hy with ⟨_, _, h⟩ | ⟨m', hm', heq⟩
      · cases h
      · cases heq
        exact Or.inl (Or.inr (by
          have hkm : k ≤ m := hm'
          rw [ite_eq_left hkm]; exact ⟨a, trivial, rfl⟩))
    · rcases hy with (h | h) | ⟨_, _, h⟩
      · cases h
      · split_ifs at h with hkn
        · exact Or.inr ⟨n, hkn, rfl⟩
        · exact h.elim
      · cases h
    · rcases hy with (h | h) | ⟨m', hm', heq⟩
      · cases h; exact Or.inl (Or.inl rfl)
      · split_ifs at h with hkn
        · obtain ⟨_, _, h'⟩ := h; cases h'
        · exact h.elim
      · cases heq
        exact Or.inr ⟨n, by change k ≤ max m n; rw [max_comm]; exact hm', rfl⟩
  · intro x k₁ k₂ hk y hy
    rcases x with a | n
    · rcases hy with ⟨b, hb, rfl⟩ | ⟨m, hm, rfl⟩
      · exact Or.inl ⟨b, Metric.ball_subset_ball (by gcongr) hb, rfl⟩
      · exact Or.inr ⟨m, hk.trans hm, rfl⟩
    · rcases hy with (rfl | h) | ⟨m, hm, rfl⟩
      · exact Or.inl (Or.inl rfl)
      · split_ifs at h with hk₂n
        · exact Or.inl (Or.inr (by simp only [hk.trans hk₂n, ↓reduceIte]; exact h))
        · exact h.elim
      · exact Or.inr ⟨m, hk.trans hm, rfl⟩
  · intro x y h
    rcases x with a | n <;> rcases y with b | m
    · congr 1
      apply eq_of_dist_eq_zero
      refine le_antisymm ?_ dist_nonneg
      by_contra hpos
      push Not at hpos
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
      rcases h k with ⟨c, hc, hce⟩ | ⟨_, _, heq⟩
      · cases hce
        rw [Metric.mem_ball, dist_comm] at hc
        exact not_lt_of_ge hk.le hc
      · cases heq
    · rcases h (m + 1) with ⟨_, _, heq⟩ | ⟨m', hm', heq⟩
      · cases heq
      · cases heq
        have : m + 1 ≤ m := hm'
        omega
    · rcases h (n + 1) with (heq | h') | ⟨_, _, heq⟩
      · cases heq
      · have hnot : ¬ n + 1 ≤ n := by omega
        simp [hnot] at h'
      · cases heq
    · congr 1
      by_contra hne
      rcases h (max n m + 1) with (heq | h') | ⟨m', hm', heq⟩
      · exact hne (nat.inj heq).symm
      · split_ifs at h' with hle
        · obtain ⟨_, _, heq'⟩ := h'; cases heq'
        · exact h'
      · cases heq
        have : max n m + 1 ≤ max n m := hm'
        omega
  · intro U
    constructor
    · rintro (rfl | ⟨hU1, hU2⟩)
      · exact fun _ h ↦ h.elim
      · intro x hx
        obtain ⟨k₂, hk₂⟩ := cofinite_bound hU2
        rcases x with a | n
        · obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU1 a hx
          obtain ⟨k₁, hk₁⟩ := exists_nat_one_div_lt hr
          refine ⟨max k₁ k₂, fun y hy ↦ ?_⟩
          rcases hy with ⟨b, hb, rfl⟩ | ⟨m, hm, rfl⟩
          · have hle : (1 : ℝ) / ((max k₁ k₂ : ℕ) + 1) ≤ 1 / ((k₁ : ℝ) + 1) := by
              gcongr; exact_mod_cast le_max_left k₁ k₂
            exact hball (Metric.ball_subset_ball (hle.trans hk₁.le) hb)
          · exact hk₂ m ((le_max_right k₁ k₂).trans hm)
        · refine ⟨max k₂ (n + 1), fun y hy ↦ ?_⟩
          rcases hy with (rfl | h) | ⟨m, hm, rfl⟩
          · exact hx
          · have hnot : ¬ max k₂ (n + 1) ≤ n := by omega
            simp [hnot] at h
          · by_cases hmn : m = n
            · exact hmn ▸ hx
            · have hm' : max k₂ (n + 1) ≤ max n m := hm
              exact hk₂ m (by omega)
    · intro h
      by_cases hne : U.Nonempty
      · right
        obtain ⟨x₀, hx₀⟩ := hne
        obtain ⟨k₀, hk₀⟩ := h x₀ hx₀
        constructor
        · rw [Metric.isOpen_iff]
          intro a ha
          obtain ⟨k, hk⟩ := h (sphere a) ha
          exact ⟨1 / ((k : ℝ) + 1), by positivity, fun b hb ↦ hk (Or.inl ⟨b, hb, rfl⟩)⟩
        · rcases x₀ with _ | n₀
          · exact (finite_lt_nat k₀).subset fun m hm ↦ by
              by_contra hge
              have hle : k₀ ≤ m := by exact Nat.le_of_not_lt hge
              exact hm (hk₀ (Or.inr ⟨m, hle, rfl⟩))
          · exact (finite_lt_nat (max k₀ (n₀ + 1))).subset fun m hm ↦ by
              by_contra hge
              have hge' : max k₀ (n₀ + 1) ≤ m := Nat.le_of_not_lt hge
              have hkm : k₀ ≤ max n₀ m :=
                (le_max_left k₀ (n₀ + 1)).trans (hge'.trans (le_max_right n₀ m))
              exact hm (hk₀ (Or.inr ⟨m, hkm, rfl⟩))
      · exact Or.inl (not_nonempty_iff_eq_empty.mp hne)

/-- A closed countable partition of `I × I^n` with one nonempty piece equals that piece. -/
private lemma cube_closed_partition_eq_univ {n : ℕ}
    (F : ℕ → Set (I × (Fin n → I)))
    (hFcl : ∀ k, IsClosed (F k))
    (hFdis : Pairwise (Disjoint on F))
    (hFcov : ⋃ k, F k = Set.univ)
    (h0 : (F 0).Nonempty) : F 0 = Set.univ := by
  by_contra hne
  let B : Set (I × (Fin n → I)) := (⋃ k, interior (F k))ᶜ
  have hBcl : IsClosed B := (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  have hBne : B.Nonempty := by
    by_contra hBe
    have hall : ∀ k, IsOpen (F k) := fun k ↦ by
      rw [isOpen_iff_mem_nhds]
      intro x hx
      have hxB : x ∉ B := by rw [not_nonempty_iff_eq_empty.mp hBe]; exact id
      simp only [B, mem_compl_iff, not_not, mem_iUnion] at hxB
      obtain ⟨m, hm⟩ := hxB
      have hmk : m = k := by
        by_contra hneq
        exact disjoint_left.mp (hFdis hneq) (interior_subset hm) hx
      subst hmk
      exact mem_interior_iff_mem_nhds.mp hm
    have hclopen : IsClopen (F 0) := ⟨hFcl 0, hall 0⟩
    rcases isClopen_iff.mp hclopen with h | h
    · exact not_nonempty_empty (h ▸ h0)
    · exact hne h
  have : CompleteSpace B := hBcl.completeSpace_coe
  have : Nonempty B := hBne.to_subtype
  have hBcov : (⋃ k : ℕ, ((Subtype.val : B → I × (Fin n → I)) ⁻¹' F k)) = Set.univ := by
    ext x
    simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
    exact mem_iUnion.mp (hFcov.symm ▸ mem_univ x.val)
  obtain ⟨k₀, hInt⟩ := nonempty_interior_of_iUnion_of_closed
    (fun k ↦ (hFcl k).preimage continuous_subtypeVal) hBcov
  obtain ⟨⟨x, hxB⟩, hxInt⟩ := hInt
  rw [mem_interior_iff_mem_nhds, nhds_induced] at hxInt
  obtain ⟨U₀, hU₀nhds, hU₀sub⟩ := mem_comap.mp hxInt
  obtain ⟨U, hUU₀, hUo, hxU⟩ := mem_nhds_iff.mp hU₀nhds
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo x hxU
  have hε2 : 0 < ε / 2 := half_pos hε
  have hcb_sub : Metric.closedBall x (ε / 2) ⊆ U :=
    (Metric.closedBall_subset_ball (half_lt_self hε)).trans hball
  have hxFk : x ∈ F k₀ := hU₀sub (hUU₀ hxU)
  have hx_not_int : x ∉ interior (F k₀) := fun h ↦ hxB (mem_iUnion.mpr ⟨k₀, h⟩)
  have hnot_sub : ¬ Metric.ball x (ε / 2) ⊆ F k₀ := fun hsub ↦
    hx_not_int (mem_interior_iff_mem_nhds.mpr
      (Filter.mem_of_superset (Metric.ball_mem_nhds x hε2) hsub))
  obtain ⟨y, hyball, hynotFk⟩ := not_subset.mp hnot_sub
  obtain ⟨m, hym⟩ := mem_iUnion.mp (hFcov.symm ▸ mem_univ y)
  have hmk : m ≠ k₀ := fun h ↦ hynotFk (h ▸ hym)
  have hconn_cb : IsPreconnected (Metric.closedBall x (ε / 2)) := by
    have hpath : IsPathConnected (Metric.closedBall x (ε / 2)) :=
      ⟨x, Metric.mem_closedBall_self hε2.le, fun z hz ↦ by
        let γ : I → I × (Fin n → I) := fun s ↦
          (⟨(1 - (s : ℝ)) * (x.1 : ℝ) + (s : ℝ) * (z.1 : ℝ),
            by nlinarith [s.property.1, s.property.2, x.1.property.1, z.1.property.1],
            by nlinarith [s.property.1, s.property.2, x.1.property.2, z.1.property.2]⟩,
           fun i ↦ ⟨(1 - (s : ℝ)) * (x.2 i : ℝ) + (s : ℝ) * (z.2 i : ℝ),
            by nlinarith [s.property.1, s.property.2, (x.2 i).property.1, (z.2 i).property.1],
            by nlinarith [s.property.1, s.property.2, (x.2 i).property.2, (z.2 i).property.2]⟩)
        have hγc : Continuous γ :=
          Continuous.prodMk
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
              (continuous_subtypeVal.mul continuous_const) |>.subtype_mk _)
            (continuous_pi fun i ↦
              ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
                (continuous_subtypeVal.mul continuous_const) |>.subtype_mk _)
        refine ⟨⟨⟨γ, hγc⟩, by ext <;> simp [γ], by ext <;> simp [γ]⟩, fun s ↦ ?_⟩
        rw [Metric.mem_closedBall, Prod.dist_eq]
        have hxz : dist z x ≤ ε / 2 := hz
        rw [Prod.dist_eq] at hxz
        have hs0 : 0 ≤ (s : ℝ) := s.property.1
        refine max_le ?_ ?_
        · have h1 : dist (x.1 : ℝ) (z.1 : ℝ) ≤ ε / 2 := by
            have : dist z.1 x.1 ≤ ε / 2 := (le_max_left _ _).trans hxz
            rw [dist_comm]; exact this
          change |(1 - (s : ℝ)) * (x.1 : ℝ) + (s : ℝ) * (z.1 : ℝ) - (x.1 : ℝ)| ≤ ε / 2
          have : (1 - (s : ℝ)) * (x.1 : ℝ) + (s : ℝ) * (z.1 : ℝ) - (x.1 : ℝ) =
              (s : ℝ) * ((z.1 : ℝ) - (x.1 : ℝ)) := by ring
          rw [this, abs_mul, abs_of_nonneg hs0]
          have : |(z.1 : ℝ) - (x.1 : ℝ)| ≤ ε / 2 := by
            simpa [Real.dist_eq, abs_sub_comm] using h1
          nlinarith [s.property.2]
        · refine (dist_pi_le_iff hε2.le).mpr fun i ↦ ?_
          have h2 : dist (z.2 i : ℝ) (x.2 i : ℝ) ≤ ε / 2 :=
            ((dist_le_pi_dist z.2 x.2 i).trans (le_max_right _ _)).trans hxz
          change |(1 - (s : ℝ)) * (x.2 i : ℝ) + (s : ℝ) * (z.2 i : ℝ) - (x.2 i : ℝ)| ≤ ε / 2
          have : (1 - (s : ℝ)) * (x.2 i : ℝ) + (s : ℝ) * (z.2 i : ℝ) - (x.2 i : ℝ) =
              (s : ℝ) * ((z.2 i : ℝ) - (x.2 i : ℝ)) := by ring
          rw [this, abs_mul, abs_of_nonneg hs0]
          have : |(z.2 i : ℝ) - (x.2 i : ℝ)| ≤ ε / 2 := by
            simpa [Real.dist_eq] using h2
          nlinarith [s.property.2]⟩
    exact hpath.isConnected.isPreconnected
  have hUFm_open : IsOpen (U ∩ F m) := by
    have heq : U ∩ F m = U ∩ interior (F m) := by
      ext z
      constructor
      · rintro ⟨hzU, hzm⟩
        have hz_not_B : z ∉ B := fun hzB ↦
          disjoint_left.mp (hFdis hmk) hzm (hU₀sub (a := ⟨z, hzB⟩) (hUU₀ hzU))
        simp only [B, mem_compl_iff, not_not, mem_iUnion] at hz_not_B
        obtain ⟨j, hj⟩ := hz_not_B
        have hjm : j = m := by
          by_contra hneq
          exact disjoint_left.mp (hFdis hneq) (interior_subset hj) hzm
        exact ⟨hzU, hjm ▸ hj⟩
      · rintro ⟨hzU, hzm⟩
        exact ⟨hzU, interior_subset hzm⟩
    rw [heq]
    exact hUo.inter isOpen_interior
  obtain ⟨w, _, hw1, hw2⟩ := hconn_cb (U ∩ F m) (F m)ᶜ hUFm_open (hFcl m).isOpen_compl
    (fun z hz ↦ by
      by_cases hzm : z ∈ F m
      · exact Or.inl ⟨hcb_sub hz, hzm⟩
      · exact Or.inr hzm)
    ⟨y, Metric.ball_subset_closedBall hyball,
      hball (Metric.ball_subset_ball (half_lt_self hε).le hyball), hym⟩
    ⟨x, Metric.mem_closedBall_self hε2.le, fun h ↦ disjoint_left.mp (hFdis hmk) h hxFk⟩
  exact hw2 hw1.2

/-- `CofiniteNatTwoSphere` is not aspherical (a nullhomotopy of `S²` cannot leave `S²`). -/
theorem not_asphericalSpace : ¬ AsphericalSpace CofiniteNatTwoSphere := by
  have : T1Space CofiniteNatTwoSphere := t1Space
  intro hasph
  have hinl_emb : IsEmbedding (sphere : EuclSphere 2 → CofiniteNatTwoSphere) := by
    refine ⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, fun _ _ h ↦ sphere.inj h⟩
    constructor
    · intro hUo
      refine isOpen_induced_iff.mpr
        ⟨(sphere '' U) ∪ (range nat), Or.inr ⟨?_, ?_⟩, ?_⟩
      · have : sphere ⁻¹' ((sphere '' U) ∪ range nat) = U := by ext a; simp
        rw [this]; exact hUo
      · have : (nat ⁻¹' ((sphere '' U) ∪ range nat))ᶜ = ∅ := by ext m; simp
        rw [this]; exact finite_empty
      · ext a; simp
    · intro hInd
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hInd
      rcases hVo with rfl | ⟨hV1, _⟩
      · exact isOpen_empty
      · exact hV1
  have hS2_asph : AsphericalSpace (EuclSphere 2) := by
    refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
    obtain ⟨fa, rfl⟩ := Quotient.exists_rep a
    obtain ⟨fb, rfl⟩ := Quotient.exists_rep b
    let fa' : GenLoop (Fin n) CofiniteNatTwoSphere (sphere x) :=
      ⟨⟨sphere ∘ fa.val, hinl_emb.continuous.comp fa.val.continuous⟩,
        fun u hu ↦ congrArg sphere (fa.property u hu)⟩
    let fb' : GenLoop (Fin n) CofiniteNatTwoSphere (sphere x) :=
      ⟨⟨sphere ∘ fb.val, hinl_emb.continuous.comp fb.val.continuous⟩,
        fun u hu ↦ congrArg sphere (fb.property u hu)⟩
    have heq := @Subsingleton.elim (HomotopyGroup.Pi n CofiniteNatTwoSphere (sphere x))
      (hasph.out (sphere x) n hn) ⟦fa'⟧ ⟦fb'⟧
    obtain ⟨H⟩ := Quotient.exact heq
    let F : ℕ → Set (I × (Fin n → I))
      | 0 => H ⁻¹' range sphere
      | k + 1 => H ⁻¹' {nat k}
    have hFcl : ∀ k, IsClosed (F k) := fun k ↦ by
      cases k with
      | zero =>
        refine isOpen_compl_iff.mp ?_
        have : (H ⁻¹' range sphere)ᶜ = H ⁻¹' range nat := by
          ext p; cases hp : H p <;> simp [hp]
        rw [this]
        have hro : IsOpen (range nat) := Or.inr ⟨by
            have : sphere ⁻¹' range nat = ∅ := by ext a; simp
            rw [this]; exact isOpen_empty,
          by
            have : (nat ⁻¹' range nat)ᶜ = ∅ := by ext m; simp
            rw [this]; exact finite_empty⟩
        exact hro.preimage H.continuous
      | succ k =>
        exact isClosed_singleton.preimage H.continuous
    have hFdis : Pairwise (Disjoint on F) := fun i j hij ↦ by
      refine disjoint_left.mpr fun p hi hj ↦ ?_
      cases i with
      | zero =>
        cases j with
        | zero => exact hij rfl
        | succ k =>
          obtain ⟨a, ha⟩ := hi
          exact absurd (ha.trans hj) (by intro h; cases h)
      | succ k =>
        cases j with
        | zero =>
          obtain ⟨a, ha⟩ := hj
          exact absurd (ha.trans hi) (by intro h; cases h)
        | succ l =>
          exact hij (congrArg Nat.succ (nat.inj (hi.symm.trans hj)))
    have hFcov : ⋃ k, F k = Set.univ := by
      ext p
      simp only [mem_iUnion, mem_univ, iff_true]
      cases hp : H p with
      | sphere a => exact ⟨0, ⟨a, hp.symm⟩⟩
      | nat k => exact ⟨k + 1, hp⟩
    have h0 : (F 0).Nonempty := ⟨(0, fun _ ↦ 0), fa.val (fun _ ↦ 0), (H.map_zero_left _).symm⟩
    have hall : F 0 = Set.univ := cube_closed_partition_eq_univ F hFcl hFdis hFcov h0
    let Hlift : I × (Fin n → I) → EuclSphere 2 := fun p ↦
      ((hall.symm ▸ mem_univ p : p ∈ F 0)).choose
    have hHlift_eq : ∀ p, sphere (Hlift p) = H p := fun p ↦
      ((hall.symm ▸ mem_univ p : p ∈ F 0)).choose_spec
    have hHlift_cont : Continuous Hlift := by
      rw [hinl_emb.continuous_iff]
      have hfun : sphere ∘ Hlift = H := funext hHlift_eq
      rw [hfun]
      exact H.continuous
    apply Quotient.sound
    exact ⟨{
      toContinuousMap := ⟨Hlift, hHlift_cont⟩
      map_zero_left := fun u ↦ sphere.inj ((hHlift_eq (0, u)).trans (H.map_zero_left u))
      map_one_left := fun u ↦ sphere.inj ((hHlift_eq (1, u)).trans (H.map_one_left u))
      prop' := fun s u hu ↦ sphere.inj ((hHlift_eq (s, u)).trans (H.prop' s u hu)) }⟩
  exact CWManifolds.sphere_not_aspherical hS2_asph

end CofiniteNatTwoSphere

/-! #### 2.4. `ℕ ⊕ 𝒫(𝒫(ℝ))` with cofinite tails in `ℕ` -/

/-- `ℕ ⊕ Set (Set ℝ)` whose open sets are either subsets of `ℕ` or cofinite on `ℕ`. -/
inductive NatPlusSupercontinuumCofinite : Type
  /-- An isolated point in `ℕ`. -/
  | nat (n : ℕ)
  /-- A limit point indexed by `Set (Set ℝ)`. -/
  | extra (y : Set (Set ℝ))

namespace NatPlusSupercontinuumCofinite

instance : TopologicalSpace NatPlusSupercontinuumCofinite where
  IsOpen U := (∀ x, extra x ∉ U) ∨ (nat ⁻¹' U)ᶜ.Finite
  isOpen_univ := Or.inr (by
    have : (nat ⁻¹' (Set.univ : Set NatPlusSupercontinuumCofinite))ᶜ = ∅ := by ext m; simp
    rw [this]; exact finite_empty)
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl fun x h ↦ hU x h.1
    · rcases hV with hV | hV
      · exact Or.inl fun x h ↦ hV x h.2
      · exact Or.inr (by
          change ((nat ⁻¹' U) ∩ (nat ⁻¹' V))ᶜ.Finite
          rw [compl_inter]
          exact hU.union hV)
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, ∃ x, extra x ∈ U
    · obtain ⟨U, hUS, x, hxU⟩ := h
      have hUfin : (nat ⁻¹' U)ᶜ.Finite :=
        (hS U hUS).resolve_left fun hno ↦ hno x hxU
      exact Or.inr (hUfin.subset (compl_subset_compl.mpr
        (preimage_mono (subset_sUnion_of_mem hUS))))
    · push Not at h
      exact Or.inl fun x ⟨U, hUS, hxU⟩ ↦ h U hUS x hxU

/-- `NatPlusSupercontinuumCofinite` is nonempty. -/
instance : Nonempty NatPlusSupercontinuumCofinite := ⟨nat 0⟩

/-- `NatPlusSupercontinuumCofinite` is nontrivial. -/
theorem nontrivial : Nontrivial NatPlusSupercontinuumCofinite :=
  ⟨nat 0, nat 1, fun h ↦ by cases nat.inj h⟩

/-- `NatPlusSupercontinuumCofinite` is `T₁`. -/
theorem t1Space : T1Space NatPlusSupercontinuumCofinite := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp (Or.inr ?_)⟩
  rcases x with n | y
  · have : (nat ⁻¹' ({nat n} : Set NatPlusSupercontinuumCofinite)ᶜ)ᶜ = {n} := by ext m; simp
    rw [this]; exact finite_singleton n
  · have : (nat ⁻¹' ({extra y} : Set NatPlusSupercontinuumCofinite)ᶜ)ᶜ = ∅ := by ext m; simp
    rw [this]; exact finite_empty

/-- `NatPlusSupercontinuumCofinite` has cardinality strictly greater than `2^𝔠`. -/
theorem not_card_le_two_pow_continuum :
    ¬ #NatPlusSupercontinuumCofinite ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum := by
  intro hle
  have h1 : #(Set (Set ℝ)) ≤ #NatPlusSupercontinuumCofinite :=
    mk_le_of_injective fun _ _ h ↦ extra.inj h
  have h2 : #(Set (Set ℝ)) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ Cardinal.continuum) := by
    rw [mk_set, mk_set, mk_real]
  exact not_lt_of_ge (h2 ▸ h1.trans hle)
    (Cardinal.cantor ((2 : Cardinal.{0}) ^ Cardinal.continuum))

/-- The isolated points of `ℕ` form a countable `π`-base. -/
theorem countablePiWeight : CountablePiWeight NatPlusSupercontinuumCofinite := by
  refine ⟨⟨range fun n : ℕ ↦ {nat n}, ⟨?_, ?_⟩, countable_range _⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact And.intro (Or.inl fun _ h ↦ by cases h) (singleton_nonempty _)
  · intro U hUo hUne
    rcases hUo with hsub | hfin
    · obtain ⟨z, hzU⟩ := hUne
      rcases z with n | y
      · exact ⟨{nat n}, ⟨n, rfl⟩, singleton_subset_iff.mpr hzU⟩
      · exact (hsub y hzU).elim
    · obtain ⟨n, hn⟩ := hfin.infinite_compl.nonempty
      exact ⟨{nat n}, ⟨n, rfl⟩, singleton_subset_iff.mpr (by simpa using hn)⟩

/-- `NatPlusSupercontinuumCofinite` is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace NatPlusSupercontinuumCofinite := by
  have : T1Space NatPlusSupercontinuumCofinite := t1Space
  refine ⟨fun s _ hs a ha b hb ↦ ?_⟩
  by_contra hne
  rcases a with n | y
  · have hclopen : IsClopen ({nat n} : Set NatPlusSupercontinuumCofinite) :=
      ⟨isClosed_singleton, Or.inl fun x h ↦ by cases h⟩
    obtain ⟨z, _, hz1, hz2⟩ := hs {nat n} {nat n}ᶜ hclopen.2 hclopen.1.isOpen_compl
      (fun z _ ↦ em (z = nat n))
      ⟨nat n, ha, rfl⟩ ⟨b, hb, Ne.symm hne⟩
    exact hz2 hz1
  · rcases b with n | y'
    · have hclopen : IsClopen ({nat n} : Set NatPlusSupercontinuumCofinite) :=
        ⟨isClosed_singleton, Or.inl fun x h ↦ by cases h⟩
      obtain ⟨z, _, hz1, hz2⟩ := hs {nat n} {nat n}ᶜ hclopen.2 hclopen.1.isOpen_compl
        (fun z _ ↦ em (z = nat n))
        ⟨nat n, hb, rfl⟩ ⟨extra y, ha, hne⟩
      exact hz2 hz1
    · have hsub_extra : ∀ z ∈ s, ∃ w, z = extra w := by
        rintro (n | w) hz
        · have hclopen : IsClopen ({nat n} : Set NatPlusSupercontinuumCofinite) :=
            ⟨isClosed_singleton, Or.inl fun x h ↦ by cases h⟩
          obtain ⟨z', _, hz1, hz2⟩ := hs {nat n} {nat n}ᶜ hclopen.2 hclopen.1.isOpen_compl
            (fun z' _ ↦ em (z' = nat n))
            ⟨nat n, hz, rfl⟩ ⟨extra y, ha, by simp⟩
          exact (hz2 hz1).elim
        · exact ⟨w, rfl⟩
      let U : Set NatPlusSupercontinuumCofinite := range nat ∪ {extra y}
      have hUo : IsOpen U := Or.inr (by
        have : (nat ⁻¹' U)ᶜ = ∅ := by ext m; simp [U]
        rw [this]; exact finite_empty)
      have hVo : IsOpen ({extra y}ᶜ : Set NatPlusSupercontinuumCofinite) :=
        isClosed_singleton.isOpen_compl
      obtain ⟨z, hzS, hzU, hzV⟩ := hs U {extra y}ᶜ hUo hVo
        (fun z _ ↦ by
          by_cases hzy : z = extra y
          · exact Or.inl (Or.inr hzy)
          · exact Or.inr hzy)
        ⟨extra y, ha, Or.inr rfl⟩ ⟨extra y', hb, Ne.symm hne⟩
      obtain ⟨w, rfl⟩ := hsub_extra z hzS
      rcases hzU with ⟨_, h⟩ | h
      · cases h
      · exact hzV h

end NatPlusSupercontinuumCofinite

/-! #### 2.5. Half-line with countably many origins -/

/-- `(0, ∞) ⊕ ℕ` where each `n : ℕ` carries a `[0, ∞)` chart gluing onto `(0, ∞)`. -/
inductive HalfLineCountableOrigins : Type
  /-- A point of the open half-line `(0, ∞)`. -/
  | pos (r : Set.Ioi (0 : ℝ))
  /-- One of the countably many origins. -/
  | origin (n : ℕ)

namespace HalfLineCountableOrigins

/-- An open set containing an origin contains an initial interval of the half-line. -/
instance : TopologicalSpace HalfLineCountableOrigins where
  IsOpen U := IsOpen (pos ⁻¹' U) ∧
    ∀ n : ℕ, origin n ∈ U → ∃ ε : ℝ, 0 < ε ∧ ∀ r : Set.Ioi (0 : ℝ), r.val < ε → pos r ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun n hn ↦ by
    obtain ⟨ε₁, hε₁, hs₁⟩ := hU.2 n hn.1
    obtain ⟨ε₂, hε₂, hs₂⟩ := hV.2 n hn.2
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun r hr ↦
      ⟨hs₁ r (hr.trans_le (min_le_left _ _)), hs₂ r (hr.trans_le (min_le_right _ _))⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · intro n hn
      obtain ⟨U, hUS, hnU⟩ := mem_sUnion.mp hn
      obtain ⟨ε, hε, hs⟩ := (hS U hUS).2 n hnU
      exact ⟨ε, hε, fun r hr ↦ mem_sUnion_of_mem (hs r hr) hUS⟩

/-- `HalfLineCountableOrigins` is nonempty. -/
instance : Nonempty HalfLineCountableOrigins := ⟨origin 0⟩

/-- `HalfLineCountableOrigins` is nontrivial. -/
theorem nontrivial : Nontrivial HalfLineCountableOrigins :=
  ⟨origin 0, origin 1, fun h ↦ by cases origin.inj h⟩

/-- `HalfLineCountableOrigins` is `T₁`. -/
theorem t1Space : T1Space HalfLineCountableOrigins := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ⟨?_, ?_⟩⟩
  · rcases x with r | n
    · have : pos ⁻¹' ({pos r} : Set HalfLineCountableOrigins)ᶜ = {r}ᶜ := by ext s; simp
      rw [this]; exact isClosed_singleton.isOpen_compl
    · have : pos ⁻¹' ({origin n} : Set HalfLineCountableOrigins)ᶜ = Set.univ := by ext s; simp
      rw [this]; exact isOpen_univ
  · rcases x with r | n
    · exact fun _ _ ↦ ⟨r.val, r.property, fun s hs heq ↦
        hs.ne (congrArg Subtype.val (pos.inj heq))⟩
    · exact fun _ _ ↦ ⟨1, zero_lt_one, fun _ _ heq ↦ by cases heq⟩

/-- `HalfLineCountableOrigins` is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space HalfLineCountableOrigins := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdis⟩ :=
    t2_separation (show (origin 0 : HalfLineCountableOrigins) ≠ origin 1 by
      intro h; cases origin.inj h)
  obtain ⟨ε₁, hε₁, hs₁⟩ := hUo.2 0 h0U
  obtain ⟨ε₂, hε₂, hs₂⟩ := hVo.2 1 h1V
  let r : Set.Ioi (0 : ℝ) := ⟨min ε₁ ε₂ / 2, half_pos (lt_min hε₁ hε₂)⟩
  exact disjoint_left.mp hdis
    (hs₁ r (by dsimp [r]; linarith [min_le_left ε₁ ε₂]))
    (hs₂ r (by dsimp [r]; linarith [min_le_right ε₁ ε₂]))

private def originChart (n : ℕ) :
    OpenPartialHomeomorph HalfLineCountableOrigins (Set.Ici (0 : ℝ)) where
  toFun
    | pos s => ⟨s.val, s.property.le⟩
    | origin _ => ⟨0, le_rfl⟩
  invFun y := if h : 0 < y.val then pos ⟨y.val, h⟩ else origin n
  source := range pos ∪ {origin n}
  target := Set.univ
  map_source' _ _ := trivial
  map_target' y _ := by
    by_cases h : 0 < y.val
    · exact Or.inl ⟨⟨y.val, h⟩, by simp [h]⟩
    · exact Or.inr (by simp [h])
  left_inv' := by
    rintro _ (⟨s, rfl⟩ | rfl)
    · simp only [show 0 < s.val from s.property, dite_true]
    · simp
  right_inv' y _ := by
    by_cases h : 0 < y.val
    · apply Subtype.ext; change (match (if h : 0 < y.val then pos ⟨y.val, h⟩ else origin n) with
        | pos s => (⟨s.val, s.property.le⟩ : Set.Ici (0 : ℝ)) | origin _ => ⟨0, le_rfl⟩).val = y.val
      rw [dite_eq_left h]
    · have hy0 : y.val = 0 := le_antisymm (le_of_not_gt h) y.property
      apply Subtype.ext; change (match (if h : 0 < y.val then pos ⟨y.val, h⟩ else origin n) with
        | pos s => (⟨s.val, s.property.le⟩ : Set.Ici (0 : ℝ)) | origin _ => ⟨0, le_rfl⟩).val = y.val
      rw [dite_eq_right h]; exact hy0.symm
  open_source := ⟨by convert isOpen_univ; ext s; simp,
    fun _ _ ↦ ⟨1, zero_lt_one, fun r _ ↦ Or.inl ⟨r, rfl⟩⟩⟩
  open_target := isOpen_univ
  continuousOn_toFun := by
    rw [continuousOn_iff_continuous_domRestrict, continuous_def]
    intro V hV
    rw [isOpen_induced_iff]
    refine ⟨{z | match z with
      | pos s => (⟨s.val, s.property.le⟩ : Set.Ici (0 : ℝ)) ∈ V
      | origin _ => (⟨0, le_rfl⟩ : Set.Ici (0 : ℝ)) ∈ V},
      ⟨hV.preimage (continuous_subtypeVal.subtype_mk _), fun _ h0 ↦ by
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV ⟨0, le_rfl⟩ h0
        exact ⟨ε, hε, fun r hr ↦ hball (by
          change dist r.val 0 < ε
          rw [Real.dist_eq, sub_zero, abs_of_pos r.property]
          exact hr)⟩⟩, ?_⟩
    ext ⟨z, _⟩; rcases z with _ | _ <;> rfl
  continuousOn_invFun := by
    rw [continuousOn_iff_continuous_domRestrict, continuous_def]
    intro U hU
    rw [isOpen_induced_iff]
    refine ⟨{y : Set.Ici (0 : ℝ) |
      (if h : 0 < y.val then pos ⟨y.val, h⟩ else origin n) ∈ U}, ?_, ?_⟩
    · rw [isOpen_iff_forall_mem_open]
      intro y hy
      by_cases hpos : 0 < y.val
      · rw [mem_ofPred_eq, dite_eq_left hpos] at hy
        obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hU.1
        refine ⟨Subtype.val ⁻¹' W ∩ {z | 0 < z.val}, fun z ⟨hzW, hzpos⟩ ↦ ?_,
          (hWo.preimage continuous_subtypeVal).inter
            (isOpen_lt continuous_const continuous_subtypeVal), ⟨?_, hpos⟩⟩
        · rw [mem_ofPred_eq, dite_eq_left (show 0 < z.val from hzpos)]
          have : (⟨z.val, hzpos⟩ : Set.Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' W := hzW
          rwa [hWeq] at this
        · have : (⟨y.val, hpos⟩ : Set.Ioi (0 : ℝ)) ∈ pos ⁻¹' U := hy
          rw [← hWeq] at this; exact this
      · rw [mem_ofPred_eq, dite_eq_right hpos] at hy
        obtain ⟨ε, hε, hsub⟩ := hU.2 n hy
        refine ⟨{z : Set.Ici (0 : ℝ) | z.val < ε}, fun z hz ↦ ?_,
          isOpen_lt continuous_subtypeVal continuous_const, by
            have : y.val = 0 := le_antisymm (le_of_not_gt hpos) y.property
            simpa [this] using hε⟩
        by_cases hzpos : 0 < z.val
        · rw [mem_ofPred_eq, dite_eq_left hzpos]; exact hsub ⟨z.val, hzpos⟩ hz
        · rw [mem_ofPred_eq, dite_eq_right hzpos]; exact hy
    · ext ⟨y, _⟩; rfl

/-- `HalfLineCountableOrigins` is locally a half-line. -/
theorem locallyHalfLine : LocalModels.Charts HalfLineCountableOrigins (Set.Ici (0 : ℝ)) :=
  ⟨fun x ↦ match x with
    | pos r => ⟨originChart 0, Or.inl ⟨r, rfl⟩⟩
    | origin n => ⟨originChart n, Or.inr rfl⟩⟩

private def contractFun (p : I × HalfLineCountableOrigins) : HalfLineCountableOrigins :=
  if h : (p.1 : ℝ) = 0 then p.2
  else match p.2 with
    | pos r => pos ⟨(1 - (p.1 : ℝ)) * r.val + (p.1 : ℝ), by
        have ht : 0 < (p.1 : ℝ) := lt_of_le_of_ne p.1.property.1 (Ne.symm h)
        have h1 : 0 ≤ (1 - (p.1 : ℝ)) * r.val :=
          mul_nonneg (sub_nonneg.mpr p.1.property.2) r.property.le
        exact add_pos_of_nonneg_of_pos h1 ht⟩
    | origin _ => pos ⟨(p.1 : ℝ), lt_of_le_of_ne p.1.property.1 (Ne.symm h)⟩

private lemma continuous_contractFun : Continuous contractFun := by
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨t, z⟩ hmem
  let g : I × Set.Ioi (0 : ℝ) → ℝ := fun p ↦ (1 - (p.1 : ℝ)) * p.2.val + (p.1 : ℝ)
  have hg_cont : Continuous g :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      (continuous_subtypeVal.comp continuous_snd)).add
      (continuous_subtypeVal.comp continuous_fst)
  by_cases ht0 : (t : ℝ) = 0
  · change contractFun (t, z) ∈ U at hmem
    unfold contractFun at hmem
    rw [dite_eq_left ht0] at hmem
    rcases z with r | n
    · obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hU.1
      have hrW : r.val ∈ W := by
        have : r ∈ pos ⁻¹' U := hmem
        rw [← hWeq] at this; exact this
      obtain ⟨V₁, V₂, hV₁o, hV₂o, htV₁, hrV₂, hprod⟩ :=
        isOpen_prod_iff.mp (hWo.preimage hg_cont) t r (by
          change g (t, r) ∈ W; simpa [g, ht0] using hrW)
      refine ⟨V₁ ×ˢ (pos '' V₂), ?_, hV₁o.prod ⟨by
          rwa [preimage_image_eq _ fun _ _ h ↦ pos.inj h], fun _ ⟨_, _, h⟩ ↦ by cases h⟩,
        htV₁, ⟨r, hrV₂, rfl⟩⟩
      rintro ⟨t', z'⟩ ⟨ht', r', hr', rfl⟩
      have hgw : g (t', r') ∈ W := hprod ⟨ht', hr'⟩
      by_cases ht'0 : (t' : ℝ) = 0
      · change contractFun (t', pos r') ∈ U
        unfold contractFun; dsimp only; rw [dite_eq_left ht'0]
        have : r' ∈ Subtype.val ⁻¹' W := by simpa [g, ht'0] using hgw
        rwa [hWeq] at this
      · change contractFun (t', pos r') ∈ U
        unfold contractFun; dsimp only; rw [dite_eq_right ht'0]
        have : (⟨g (t', r'), add_pos_of_nonneg_of_pos
            (mul_nonneg (sub_nonneg.mpr t'.property.2) r'.property.le)
            (lt_of_le_of_ne t'.property.1 (Ne.symm ht'0))⟩ :
            Set.Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' W := hgw
        rwa [hWeq] at this
    · obtain ⟨ε, hε, hsub⟩ := hU.2 n hmem
      let T : Set I := {s : I | (s : ℝ) < ε / 2}
      let S : Set HalfLineCountableOrigins :=
        (pos '' {r : Set.Ioi (0 : ℝ) | r.val < ε / 2}) ∪ {origin n}
      refine ⟨T ×ˢ S, ?_, (isOpen_lt continuous_subtypeVal continuous_const).prod ⟨?_, ?_⟩,
        by change (t : ℝ) < ε / 2; rw [ht0]; positivity, Or.inr rfl⟩
      · rintro ⟨t', z'⟩ ⟨ht', hz'⟩
        rcases hz' with ⟨r', hr', rfl⟩ | rfl
        · by_cases ht'0 : (t' : ℝ) = 0
          · change contractFun (t', pos r') ∈ U
            unfold contractFun; dsimp only; rw [dite_eq_left ht'0]
            exact hsub r' (by linarith [show r'.val < ε / 2 from hr'])
          · change contractFun (t', pos r') ∈ U
            unfold contractFun; dsimp only; rw [dite_eq_right ht'0]
            apply hsub
            have hrp : 0 < r'.val := r'.property
            have ht'1 : 0 ≤ (t' : ℝ) := t'.property.1
            have hr1 : (1 - (t' : ℝ)) * r'.val ≤ r'.val := by nlinarith
            linarith [show (t' : ℝ) < ε / 2 from ht', show r'.val < ε / 2 from hr']
        · by_cases ht'0 : (t' : ℝ) = 0
          · change contractFun (t', origin n) ∈ U
            unfold contractFun; dsimp only; rw [dite_eq_left ht'0]; exact hmem
          · change contractFun (t', origin n) ∈ U
            unfold contractFun; dsimp only; rw [dite_eq_right ht'0]
            exact hsub _ (by linarith [show (t' : ℝ) < ε / 2 from ht'])
      · convert isOpen_lt continuous_subtypeVal (continuous_const (y := ε / 2)) using 1
        ext r; simp [S]
      · intro _ hm
        rcases hm with ⟨_, _, h⟩ | _
        · cases h
        · exact ⟨ε / 2, by positivity, fun r hr ↦ Or.inl ⟨r, hr, rfl⟩⟩
  · have hT : IsOpen {s : I | 0 < (s : ℝ)} := isOpen_lt continuous_const continuous_subtypeVal
    have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht0)
    rcases z with r | n
    · obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hU.1
      have hgw : g (t, r) ∈ W := by
        have hm' : contractFun (t, pos r) ∈ U := hmem
        dsimp only [contractFun] at hm'
        rw [dite_eq_right ht0] at hm'
        have : (⟨g (t, r), add_pos_of_nonneg_of_pos
            (mul_nonneg (sub_nonneg.mpr t.property.2) r.property.le) htpos⟩ :
            Set.Ioi (0 : ℝ)) ∈ pos ⁻¹' U := hm'
        rw [← hWeq] at this; exact this
      obtain ⟨V₁, V₂, hV₁o, hV₂o, htV₁, hrV₂, hprod⟩ :=
        isOpen_prod_iff.mp (hWo.preimage hg_cont) t r hgw
      refine ⟨(V₁ ∩ {s | 0 < (s : ℝ)}) ×ˢ (pos '' V₂), ?_,
        (hV₁o.inter hT).prod ⟨by rwa [preimage_image_eq _ fun _ _ h ↦ pos.inj h],
          fun _ ⟨_, _, h⟩ ↦ by cases h⟩,
        ⟨htV₁, htpos⟩, ⟨r, hrV₂, rfl⟩⟩
      rintro ⟨t', z'⟩ ⟨⟨ht', ht'pos⟩, r', hr', rfl⟩
      have ht'p : 0 < (t' : ℝ) := ht'pos
      change contractFun (t', pos r') ∈ U
      unfold contractFun
      rw [dite_eq_right ht'p.ne']
      have : (⟨g (t', r'), add_pos_of_nonneg_of_pos
          (mul_nonneg (sub_nonneg.mpr t'.property.2) r'.property.le) ht'p⟩ :
          Set.Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' W := hprod ⟨ht', hr'⟩
      rwa [hWeq] at this
    · obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.mp hU.1
      have htw : (t : ℝ) ∈ W := by
        have hm' : contractFun (t, origin n) ∈ U := hmem
        unfold contractFun at hm'
        rw [dite_eq_right ht0] at hm'
        have : (⟨(t : ℝ), htpos⟩ : Set.Ioi (0 : ℝ)) ∈ pos ⁻¹' U := hm'
        rw [← hWeq] at this; exact this
      obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hWo (t : ℝ) htw
      let T' : Set I := {s : I | 0 < (s : ℝ) ∧ |(s : ℝ) - (t : ℝ)| < δ / 2}
      let S' : Set HalfLineCountableOrigins :=
        (pos '' {r : Set.Ioi (0 : ℝ) | r.val < δ / 2}) ∪ {origin n}
      refine ⟨T' ×ˢ S', ?_,
        (hT.inter (isOpen_lt (continuous_abs.comp (continuous_subtypeVal.sub continuous_const))
          continuous_const)).prod ⟨?_, ?_⟩,
        ⟨htpos, by
          simp only [sub_self, abs_zero, Nat.ofNat_pos, div_pos_iff_of_pos_right]
          exact hδ⟩, Or.inr rfl⟩
      · rintro ⟨t', z'⟩ ⟨⟨ht'pos, ht'd⟩, hz'⟩
        have ht'p : 0 < (t' : ℝ) := ht'pos
        change contractFun (t', z') ∈ U
        unfold contractFun
        rw [dite_eq_right ht'p.ne']
        rcases hz' with ⟨r', hr', rfl⟩ | rfl
        · have hdist : |(1 - (t' : ℝ)) * r'.val + (t' : ℝ) - (t : ℝ)| < δ := by
            have hrp : 0 < r'.val := r'.property
            have ht'0 : 0 ≤ (t' : ℝ) := t'.property.1
            have ht'd' : |(t' : ℝ) - (t : ℝ)| < δ / 2 := ht'd
            have h1 : |(1 - (t' : ℝ)) * r'.val| ≤ r'.val := by
              rw [abs_of_nonneg (mul_nonneg (sub_nonneg.mpr t'.property.2) hrp.le)]
              nlinarith
            have h2 := abs_add_le ((1 - (t' : ℝ)) * r'.val) ((t' : ℝ) - (t : ℝ))
            have h3 : r'.val < δ / 2 := hr'
            have heq : (1 - (t' : ℝ)) * r'.val + (t' : ℝ) - (t : ℝ) =
                (1 - (t' : ℝ)) * r'.val + ((t' : ℝ) - (t : ℝ)) := by ring
            rw [heq]
            linarith
          have hmemW : (⟨(1 - (t' : ℝ)) * r'.val + (t' : ℝ),
              add_pos_of_nonneg_of_pos
                (mul_nonneg (sub_nonneg.mpr t'.property.2) r'.property.le) ht'p⟩ :
              Set.Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' W := by
            apply hball
            simpa [Real.dist_eq] using hdist
          rwa [hWeq] at hmemW
        · have hmemW : (⟨(t' : ℝ), ht'p⟩ : Set.Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' W := by
            apply hball
            simpa [Real.dist_eq] using ht'd.trans (half_lt_self hδ)
          rwa [hWeq] at hmemW
      · convert isOpen_lt continuous_subtypeVal (continuous_const (y := δ / 2)) using 1
        ext r; simp [S']
      · intro _ hm
        rcases hm with ⟨_, _, h⟩ | _
        · cases h
        · exact ⟨δ / 2, by positivity, fun r hr ↦ Or.inl ⟨r, hr, rfl⟩⟩

/-- `HalfLineCountableOrigins` is contractible. -/
theorem contractibleSpace : ContractibleSpace HalfLineCountableOrigins :=
  (contractible_iff_id_nullhomotopic HalfLineCountableOrigins).mpr
    ⟨pos ⟨1, zero_lt_one⟩, ⟨{
      toContinuousMap := ⟨contractFun, continuous_contractFun⟩
      map_zero_left := fun z ↦ by
        unfold contractFun; dsimp only; rw [dite_eq_left (by simp : ((0 : I) : ℝ) = 0)]; rfl
      map_one_left := fun z ↦ by
        unfold contractFun; dsimp only; rw [dite_eq_right (by simp : ((1 : I) : ℝ) ≠ 0)]
        rcases z with _ | _ <;> simp }⟩⟩

/-- `HalfLineCountableOrigins` is not paracompact: the open cover `{pos '' univ ∪ {origin n}}`
admits no locally finite open refinement at `origin 0`. -/
theorem not_paracompactSpace : ¬ ParacompactSpace HalfLineCountableOrigins := by
  intro hP
  let U : ℕ → Set HalfLineCountableOrigins := fun n ↦ range pos ∪ {origin n}
  have hUo : ∀ n : ℕ, IsOpen (U n) := fun n ↦
    ⟨by convert isOpen_univ; ext s; simp [U],
     fun _ _ ↦ ⟨1, zero_lt_one, fun r _ ↦ Or.inl ⟨r, rfl⟩⟩⟩
  have hUcov : ⋃ n : ℕ, U n = Set.univ := eq_univ_of_forall fun z ↦ by
    rcases z with r | n
    · exact mem_iUnion.mpr ⟨0, Or.inl ⟨r, rfl⟩⟩
    · exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
  obtain ⟨ι, V, hVo, hVcov, hVlf, hVref⟩ := hP.locallyFinite_refinement ℕ U hUo hUcov
  have hpick : ∀ n : ℕ, ∃ i : ι, origin n ∈ V i := fun n ↦
    mem_iUnion.mp (hVcov.symm ▸ mem_univ (origin n))
  choose idx hidx using hpick
  have hinj : Function.Injective idx := fun n m heq ↦ by
    obtain ⟨k, hk⟩ := hVref (idx n)
    have hn : origin n ∈ U k := hk (hidx n)
    have hm : origin m ∈ U k := hk (heq ▸ hidx m)
    rcases hn with ⟨_, h⟩ | h1
    · cases h
    · rcases hm with ⟨_, h⟩ | h2
      · cases h
      · exact (origin.inj h1).trans (origin.inj h2).symm
  obtain ⟨W, hWnhds, hWfin⟩ := hVlf (origin 0)
  obtain ⟨W₀, hW₀W, hW₀o, h0W₀⟩ := mem_nhds_iff.mp hWnhds
  obtain ⟨ε, hε, hεsub⟩ := hW₀o.2 0 h0W₀
  have hinf : (range idx ∩ {i : ι | (V i ∩ W).Nonempty}).Infinite := by
    refine (Set.infinite_range_of_injective hinj).mono ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨⟨n, rfl⟩, ?_⟩
    obtain ⟨δ, hδ, hδsub⟩ := (hVo (idx n)).2 n (hidx n)
    let r : Set.Ioi (0 : ℝ) := ⟨min ε δ / 2, half_pos (lt_min hε hδ)⟩
    exact ⟨pos r, hδsub r (by dsimp [r]; linarith [min_le_right ε δ]),
      hW₀W (hεsub r (by dsimp [r]; linarith [min_le_left ε δ]))⟩
  exact hinf (hWfin.subset fun _ h ↦ h.2)

end HalfLineCountableOrigins

end TopologyByExample
