/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Resolved.Frames

/-!
# Open-compact images of separable metrizable spaces in two steps

Every space obtained from a separable metrizable space by finitely many continuous open
surjections with compact Hausdorff fibres is second countable. Conversely let `Y` be a second
countable `T₁` space. Its characteristic functions of basic open sets embed it in a countable power
of the Sierpiński space. The Sierpiński space is the image of a convergent sequence with two
limits, under the map sending one limit to the closed point and all other points to the open one;
and the sequence with two limits is the image of two disjoint convergent sequences. Both maps are
continuous, open and onto with compact Hausdorff fibres. These properties pass to countable powers
and to full preimages, so `Y` is reached in two steps. If `Y` is Hausdorff, so is the middle space.

Thus the classes `MOBI₁(separable)` and `MOBI₂(separable)` coincide with their second generations,
and consist of the second countable `T₁` and Hausdorff spaces. This settles TBE-OP-4640,
TBE-OP-4545, TBE-OP-4725 and TBE-OP-4641, questions of Bennett and Chaber.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.MobiSeparable

open Opit1MobiOrderedCpMauldin

/-! ### The two building blocks -/

/-- A convergent sequence with two limits. -/
private inductive Two : Type
  | pt (n : ℕ)
  | lim (b : Bool)

private instance : TopologicalSpace Two where
  IsOpen U := ∀ b, Two.lim b ∈ U → ∃ n, ∀ j ≥ n, Two.pt j ∈ U
  isOpen_univ := fun _ _ => ⟨0, fun _ _ => trivial⟩
  isOpen_inter := by
    intro U V hU hV b hb
    obtain ⟨m, hm⟩ := hU b hb.1
    obtain ⟨n, hn⟩ := hV b hb.2
    exact ⟨max m n, fun j hj => ⟨hm j (le_of_max_le_left hj), hn j (le_of_max_le_right hj)⟩⟩
  isOpen_sUnion := by
    rintro S hS b ⟨U, hU, hb⟩
    exact (hS U hU b hb).imp fun n hn j hj => ⟨U, hU, hn j hj⟩

private theorem isOpen_two {U : Set Two} :
    IsOpen U ↔ ∀ b, Two.lim b ∈ U → ∃ n, ∀ j ≥ n, Two.pt j ∈ U := Iff.rfl

private theorem isOpen_pt (n : ℕ) : IsOpen {Two.pt n} := by
  intro b hb
  cases hb

private instance : T1Space Two := by
  refine ⟨fun x => isOpen_compl_iff.mp fun b _ => ?_⟩
  cases x with
  | pt n =>
    refine ⟨n + 1, fun j hj => ?_⟩
    simp only [mem_compl_iff, mem_singleton_iff, Two.pt.injEq]
    lia
  | lim b' => exact ⟨0, fun j _ => by simp⟩

/-- The map onto the Sierpiński space. -/
private def q : Two → Prop
  | .lim false => False
  | _ => True

private theorem continuous_q : Continuous q := by
  refine continuous_Prop.mpr fun b hb => ⟨0, fun j _ => trivial⟩

private theorem isOpenMap_q : IsOpenMap q := by
  intro U hU
  by_cases h : Two.lim false ∈ U
  · obtain ⟨n, hn⟩ := isOpen_two.mp hU false h
    have : q '' U = univ := by
      refine eq_univ_of_forall fun p => ?_
      by_cases hp : p
      · exact ⟨Two.pt n, hn n le_rfl, by simp [q, hp]⟩
      · exact ⟨_, h, by simp [q, hp]⟩
    rw [this]
    exact isOpen_univ
  · rcases U.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · simp
    · have : q '' U = {True} := by
        refine Subset.antisymm ?_ ?_
        · rintro _ ⟨y, hy, rfl⟩
          rcases y with n | _ | _
          · rfl
          · exact (h hy).elim
          · rfl
        · rintro _ rfl
          refine ⟨x, hx, ?_⟩
          rcases x with n | _ | _
          · rfl
          · exact (h hx).elim
          · rfl
      rw [this]
      exact isOpen_singleton_true

private theorem surjective_q : Surjective q := fun p => by
  by_cases hp : p
  · exact ⟨.pt 0, by simp [q, hp]⟩
  · exact ⟨.lim false, by simp [q, hp]⟩

private theorem isCompact_q (p : Prop) : IsCompact (q ⁻¹' {p}) := by
  by_cases hp : p
  · have : q ⁻¹' {p} = {x | x ≠ .lim false} := by
      ext x
      rcases x with n | _ | _ <;> simp [q, hp]
    rw [this]
    refine isCompact_of_finite_subcover fun U hU hc => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show Two.lim true ∈ {x | x ≠ .lim false} by simp))
    obtain ⟨n, hn⟩ := isOpen_two.mp (hU i) true hi
    have hj (j : ℕ) : ∃ i, Two.pt j ∈ U i := mem_iUnion.mp (hc (by simp))
    choose f hf using hj
    classical
    refine ⟨insert i ((Finset.range n).image f), fun x hx => ?_⟩
    rcases x with j | _ | _
    · by_cases hjn : n ≤ j
      · exact mem_iUnion₂.mpr ⟨i, by simp, hn j hjn⟩
      · refine mem_iUnion₂.mpr ⟨f j, ?_, hf j⟩
        exact Finset.mem_insert_of_mem (Finset.mem_image_of_mem _
          (Finset.mem_range.mpr (not_le.mp hjn)))
    · exact (hx rfl).elim
    · exact mem_iUnion₂.mpr ⟨i, by simp, hi⟩
  · have : q ⁻¹' {p} = {.lim false} := by
      ext x
      rcases x with n | _ | _ <;> simp [q, hp]
    rw [this]
    exact isCompact_singleton

/-- Distinct points in a fibre are separated by open sets of the domain. -/
private def FibreSep {X Y : Type} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ a b, a ≠ b → f a = f b → ∃ U V, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧ Disjoint U V

private theorem fibreSep_q : FibreSep q := by
  have key (n : ℕ) : ∃ U V, IsOpen U ∧ IsOpen V ∧ Two.pt n ∈ U ∧ Two.lim true ∈ V ∧
      Disjoint U V := by
    refine ⟨{.pt n}, {x | x = .lim true ∨ ∃ j > n, x = .pt j}, isOpen_pt n, ?_, rfl, Or.inl rfl, ?_⟩
    · exact fun b _ => ⟨n + 1, fun j hj => Or.inr ⟨j, hj, rfl⟩⟩
    · refine disjoint_singleton_left.mpr ?_
      rintro (h | ⟨j, hj, h⟩)
      · cases h
      · cases h
        exact lt_irrefl _ hj
  have hne : (True : Prop) ≠ False := true_ne_false
  intro a b hab h
  rcases a with m | _ | _ <;> rcases b with n | _ | _
  · exact ⟨{.pt m}, {.pt n}, isOpen_pt m, isOpen_pt n, rfl, rfl, disjoint_singleton.mpr hab⟩
  · exact (hne h).elim
  · exact key m
  · exact (hne h.symm).elim
  · exact (hab rfl).elim
  · exact (hne h.symm).elim
  · obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := key n
    exact ⟨V, U, hV, hU, h2, h1, h3.symm⟩
  · exact (hne h).elim
  · exact (hab rfl).elim

/-- The map from two convergent sequences identifying all pairs of terms. -/
private def r : OnePoint ℕ × Bool → Two
  | (some n, _) => .pt n
  | (none, b) => .lim b

private theorem r_coe (n : ℕ) (b : Bool) : r ((n : OnePoint ℕ), b) = .pt n := rfl

private theorem r_infty (b : Bool) : r (OnePoint.infty, b) = .lim b := rfl

private theorem tendsto_coe : Tendsto (fun n : ℕ => (n : OnePoint ℕ)) atTop (𝓝 OnePoint.infty) :=
  OnePoint.continuous_iff_from_nat id |>.mp continuous_id

private theorem continuous_r : Continuous r := by
  refine continuous_prod_of_discrete_right.mpr fun b => ?_
  refine (OnePoint.continuous_iff_from_nat _).mpr ?_
  refine tendsto_nhds.mpr fun U hU hb => ?_
  obtain ⟨n, hn⟩ := isOpen_two.mp hU b hb
  exact mem_atTop_sets.mpr ⟨n, hn⟩

private theorem isOpenMap_r : IsOpenMap r := by
  rintro U hU b ⟨⟨x, b'⟩, hx, hxb⟩
  induction x using OnePoint.rec with
  | coe n => cases hxb
  | infty =>
    cases hxb
    have ht : Tendsto (fun n : ℕ => ((n : OnePoint ℕ), b)) atTop (𝓝 (OnePoint.infty, b)) :=
      tendsto_coe.prodMk_nhds tendsto_const_nhds
    obtain ⟨n, hn⟩ := mem_atTop_sets.mp (ht (hU.mem_nhds hx))
    exact ⟨n, fun j hj => ⟨_, hn j hj, rfl⟩⟩

private theorem surjective_r : Surjective r := by
  rintro (n | b)
  exacts [⟨((n : OnePoint ℕ), true), rfl⟩, ⟨(OnePoint.infty, b), rfl⟩]

private theorem fst_eq {x y : OnePoint ℕ × Bool} (h : r x = r y) : x.1 = y.1 := by
  obtain ⟨x, b⟩ := x
  obtain ⟨y, c⟩ := y
  rcases x with _ | m <;> rcases y with _ | n
  · rfl
  · cases h
  · cases h
  · cases h
    rfl

private theorem isCompact_r (p : Two) : IsCompact (r ⁻¹' {p}) := by
  obtain ⟨x, rfl⟩ := surjective_r p
  refine Set.Finite.isCompact (((finite_singleton x.1).prod finite_univ).subset fun y hy => ?_)
  exact ⟨fst_eq hy, mem_univ _⟩

/-! ### Powers and restrictions -/

private theorem fibreSep_pi {X Y : Type} [TopologicalSpace X] {f : X → Y} (hf : FibreSep f) :
    FibreSep (Pi.map fun _ : ℕ => f) := by
  intro a b hab h
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hab
  obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := hf (a i) (b i) hi (congrFun h i)
  exact ⟨_, _, hU.preimage (continuous_apply i), hV.preimage (continuous_apply i), h1, h2,
    h3.preimage _⟩

private theorem isCompact_pi {X Y : Type} [TopologicalSpace X] {f : X → Y}
    (hf : ∀ y, IsCompact (f ⁻¹' {y})) (y : ℕ → Y) :
    IsCompact ((Pi.map fun _ : ℕ => f) ⁻¹' {y}) := by
  have : (Pi.map fun _ : ℕ => f) ⁻¹' {y} = univ.pi fun i => f ⁻¹' {y i} := by
    ext x
    simp [funext_iff]
  rw [this]
  exact isCompact_univ_pi fun i => hf (y i)

private theorem fibreSep_restrict {X Y : Type} [TopologicalSpace X] {f : X → Y} (hf : FibreSep f)
    (S : Set Y) : FibreSep (S.restrictPreimage f) := by
  intro a b hab h
  obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := hf a.val b.val (fun h => hab (Subtype.ext h))
    (congrArg Subtype.val h)
  exact ⟨_, _, hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal, h1, h2,
    h3.preimage _⟩

private theorem bicompact_restrict {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hc : Continuous f) (ho : IsOpenMap f) (hs : Surjective f)
    (hK : ∀ y, IsCompact (f ⁻¹' {y})) (hf : FibreSep f) (S : Set Y) :
    IsOpenBicompactMap (S.restrictPreimage f) := by
  refine ⟨hc.restrictPreimage, ho.restrictPreimage S, ?_, fun y => ⟨?_, ⟨?_⟩⟩⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨⟨x, hy⟩, rfl⟩
  · rw [IsEmbedding.subtypeVal.isCompact_iff]
    convert hK y.val using 1
    ext x
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact congrArg Subtype.val hx
    · intro hx
      have hx : f x = y.val := hx
      exact ⟨⟨x, show f x ∈ S from hx ▸ y.property⟩, Subtype.ext hx, rfl⟩
  · intro a b hab
    obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := fibreSep_restrict hf S a.val b.val
      (fun h => hab (Subtype.ext h)) (a.property.trans b.property.symm)
    exact ⟨_, _, hU.preimage continuous_subtypeVal, hV.preimage continuous_subtypeVal, h1, h2,
      h3.preimage _⟩

private theorem t2_of_fibreSep {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} (hc : Continuous f) (hf : FibreSep f) : T2Space X := by
  refine ⟨fun a b hab => ?_⟩
  by_cases h : f a = f b
  · exact hf a b hab h
  · obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := t2_separation h
    exact ⟨_, _, hU.preimage hc, hV.preimage hc, h1, h2, h3.preimage _⟩

/-! ### The chain -/

section

variable (Y : Type) [TopologicalSpace Y]

/-- The characteristic functions of the members of a countable base. -/
private theorem exists_embedding [T0Space Y] [SecondCountableTopology Y] :
    ∃ e : Y → ℕ → Prop, IsEmbedding e := by
  obtain ⟨B, hB⟩ := TopologicalSpace.exists_countable_basis Y
  obtain ⟨b, hb⟩ := (hB.1.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hbo (i : ℕ) : IsOpen (b i) := by
    rcases (hb ▸ mem_range_self i : b i ∈ insert ∅ B) with h | h
    · rw [h]; exact isOpen_empty
    · exact hB.2.2.isOpen h
  let e : Y → ℕ → Prop := fun y i => y ∈ b i
  have hc : Continuous e := continuous_pi fun i => continuous_Prop.mpr (hbo i)
  have hi : IsInducing e := by
    refine isInducing_iff_nhds.mpr fun y => le_antisymm (hc.tendsto y).le_comap ?_
    intro U hU
    obtain ⟨V, hV, hyV, hVU⟩ := hB.2.2.mem_nhds_iff.mp hU
    obtain ⟨i, rfl⟩ := (hb ▸ mem_insert_of_mem ∅ hV : V ∈ range b)
    refine mem_comap.mpr ⟨(fun s => s i) ⁻¹' {True}, ?_, fun z hz => hVU (of_eq_true hz)⟩
    exact (isOpen_singleton_true.preimage (continuous_apply i)).mem_nhds (eq_true hyV)
  exact ⟨e, hi, hi.injective⟩

private theorem exists_gen (Sep : ∀ (X : Type), TopologicalSpace X → Prop) {X₀ X₁ X₂ : Type}
    [t₀ : TopologicalSpace X₀] [t₁ : TopologicalSpace X₁] [t₂ : TopologicalSpace X₂]
    (h0 : MetrizableSpace X₀) (h0' : SeparableSpace X₀) (h1 : Sep X₁ t₁) (h2 : Sep X₂ t₂)
    {f : X₀ → X₁} {g : X₁ → X₂} (hf : IsOpenBicompactMap f) (hg : IsOpenBicompactMap g)
    (e : X₂ ≃ₜ Y) : InMobiGen Sep @IsSeparableClass @AnyFiberClass 2 Y := by
  let X : Fin 3 → Type := fun j => match j with
    | 0 => X₀
    | 1 => X₁
    | 2 => X₂
  let t : ∀ j, TopologicalSpace (X j) := fun j => match j with
    | 0 => t₀
    | 1 => t₁
    | 2 => t₂
  refine ⟨X, t, h0, h0', ?_, ?_, ⟨e⟩⟩
  · intro j hj
    match j with
    | 0 => exact (hj rfl).elim
    | 1 => exact h1
    | 2 => exact h2
  · intro j
    match j with
    | 0 => exact ⟨f, hf, fun _ => trivial⟩
    | 1 => exact ⟨g, hg, fun _ => trivial⟩

/-- Second countable spaces in the class are reached in two steps. -/
private theorem two_steps [T0Space Y] [SecondCountableTopology Y]
    (Sep : ∀ (X : Type), TopologicalSpace X → Prop)
    (h1 : ∀ (S : Set (ℕ → Prop)), Nonempty (S ≃ₜ Y) →
      Sep ((Pi.map fun _ : ℕ => q) ⁻¹' S) inferInstance ∧ Sep S inferInstance) :
    InMobiGen Sep @IsSeparableClass @AnyFiberClass 2 Y := by
  obtain ⟨e, he⟩ := exists_embedding Y
  have hQ := bicompact_restrict (f := Pi.map fun _ : ℕ => q) (.piMap fun _ => continuous_q)
    (.piMap (fun _ => isOpenMap_q) (.of_forall fun _ => surjective_q))
    (Surjective.piMap fun _ => surjective_q) (isCompact_pi isCompact_q)
    (fibreSep_pi fibreSep_q) (range e)
  have hR := bicompact_restrict (f := Pi.map fun _ : ℕ => r) (.piMap fun _ => continuous_r)
    (.piMap (fun _ => isOpenMap_r) (.of_forall fun _ => surjective_r))
    (Surjective.piMap fun _ => surjective_r) (isCompact_pi isCompact_r)
    (fun a b hab _ => t2_separation hab) ((Pi.map fun _ : ℕ => q) ⁻¹' range e)
  have := Frames.metrizableSpace_sequence
  have : SeparableSpace (OnePoint ℕ) := inferInstance
  have : SecondCountableTopology (OnePoint ℕ) := inferInstance
  obtain ⟨h2, h3⟩ := h1 (range e) ⟨he.toHomeomorph.symm⟩
  exact exists_gen Y Sep inferInstance inferInstance h2 h3 hR hQ he.toHomeomorph.symm

/-- All spaces reached from separable metrizable ones are second countable. -/
private theorem secondCountable_of_gen (Sep : ∀ (X : Type), TopologicalSpace X → Prop) (k : ℕ)
    (h : InMobiGen Sep @IsSeparableClass @AnyFiberClass k Y) : SecondCountableTopology Y := by
  obtain ⟨X, t, h0, hs, -, hf, ⟨e⟩⟩ := h
  have key : ∀ j (hj : j < k + 1), @SecondCountableTopology (X ⟨j, hj⟩) (t ⟨j, hj⟩) := by
    intro j
    induction j with
    | zero =>
      intro _
      have : SeparableSpace (X 0) := hs
      let := metrizableSpaceMetric (X 0)
      exact UniformSpace.secondCountable_of_separable (X 0)
    | succ j ih =>
      intro hj
      obtain ⟨f, ⟨hc, ho, hs, -⟩, -⟩ := hf ⟨j, Nat.lt_of_succ_lt_succ hj⟩
      have := ih (Nat.lt_of_succ_lt hj)
      exact IsOpenQuotientMap.secondCountableTopology ⟨hs, hc, ho⟩
  have := key k (Nat.lt_succ_self k)
  exact e.symm.isEmbedding.secondCountableTopology

private theorem sep_of_gen (Sep : ∀ (X : Type), TopologicalSpace X → Prop) (k : ℕ)
    (h : InMobiGen Sep @IsSeparableClass @AnyFiberClass (k + 1) Y) :
    ∃ (Z : Type) (tZ : TopologicalSpace Z), Sep Z tZ ∧ Nonempty (Z ≃ₜ Y) := by
  obtain ⟨X, t, -, -, h, -, e⟩ := h
  exact ⟨_, _, h ⟨k + 1, Nat.lt_succ_self _⟩ (Nat.succ_ne_zero k), e⟩

end

/-- Every member of `MOBI₁(separable)` lies in the second generation. -/
theorem op4640 : Mobi1SeparableSecondGen := by
  rintro Y _ ⟨k, h⟩
  have := secondCountable_of_gen Y _ _ h
  obtain ⟨Z, _, hZ, ⟨e⟩⟩ := sep_of_gen Y _ _ h
  have : T1Space Z := hZ
  have : T1Space Y := e.symm.isEmbedding.t1Space
  refine two_steps Y _ fun S ⟨e⟩ => ⟨?_, ?_⟩
  · exact (inferInstance : T1Space ((Pi.map fun _ : ℕ => q) ⁻¹' S))
  · exact e.isEmbedding.t1Space

/-- Every member of `MOBI₂(separable)` lies in the second generation. -/
theorem op4545 : Mobi2SeparableSecondGen := by
  rintro Y _ ⟨k, h⟩
  have := secondCountable_of_gen Y _ _ h
  obtain ⟨Z, _, hZ, ⟨e⟩⟩ := sep_of_gen Y _ _ h
  have : T2Space Z := hZ
  have : T2Space Y := e.symm.isEmbedding.t2Space
  refine two_steps Y _ fun S ⟨e⟩ => ?_
  have hS : T2Space S := e.isEmbedding.t2Space
  refine ⟨?_, hS⟩
  exact t2_of_fibreSep (f := S.restrictPreimage (Pi.map fun _ : ℕ => q))
    (Continuous.restrictPreimage (.piMap fun _ => continuous_q))
    (fibreSep_restrict (fibreSep_pi fibreSep_q) S)

/-- The generations of `MOBI₁(separable)` are bounded. -/
theorem op4725 : Mobi1SeparableBoundedGen := ⟨1, op4640⟩

/-- The generations of `MOBI₂(separable)` are bounded. -/
theorem op4641 : Mobi2SeparableBoundedGen := ⟨1, op4545⟩

end TopologyByExample.OpenProblems.Resolved.MobiSeparable
