/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# A chain of Hausdorff spaces with exactly two compatible topologies

Let `𝓤` be an ultrafilter on `ω₁` that contains all final segments. The points of the space are
the countable ordinals `ξ`, a point `z_E` for each set `E` of countable ordinals that is not in
`𝓤`, a point `x₀`, and isolated points `(ξ, E, k)` for `k < ω`. A neighbourhood of `ξ` contains
all but finitely many of the points `(ξ, E, k)`, and a neighbourhood of `z_E` contains the points
`(ξ, E, k)` with `ξ ∈ E` from some `ξ` on. In the first topology a neighbourhood of `x₀` contains
all but finitely many of the points `(ξ, E, k)` for `𝓤`-almost all `ξ`. In the second topology it
must also contain these ordinals `ξ`.

Let `S_α` be the subspace of all points other than the ordinals `ξ ≥ α`. Both topologies agree on
all `S_α`. In a Hausdorff topology with these restrictions to all `S_α`, the points other than `x₀`
have neighbourhoods that contain only a bounded set of ordinals, since otherwise the points `z_E`
would determine the traces of the neighbourhoods as the ultrafilter `𝓤`, and the point would not be
separated from `x₀`. The same argument leaves two possibilities at `x₀`. This settles TBE-OP-4647,
a question of T. LaBerge.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ChainTopologies

section

variable {L : Type} [LinearOrder L] {𝓤 : Ultrafilter L}

/-- The points of the space. -/
private inductive Pt (𝓤 : Ultrafilter L) : Type
  | low (ξ : L) : Pt 𝓤
  | edge (E : Set L) (h : E ∉ 𝓤) : Pt 𝓤
  | apex : Pt 𝓤
  | iso (ξ : L) (E : Set L) (k : ℕ) : Pt 𝓤

open Pt

/-- All but finitely many of the isolated points at `ξ` belong to the set. -/
private def Full (T : Set (Pt 𝓤)) (ξ : L) : Prop :=
  {q : Set L × ℕ | iso ξ q.1 q.2 ∉ T}.Finite

omit [LinearOrder L] in
private theorem Full.mono {T T' : Set (Pt 𝓤)} {ξ : L} (h : Full T ξ)
    (hT : ∀ E k, iso ξ E k ∈ T → iso ξ E k ∈ T') : Full T' ξ :=
  h.subset fun _ hq hq' => hq (hT _ _ hq')

omit [LinearOrder L] in
private theorem Full.inter {T T' : Set (Pt 𝓤)} {ξ : L} (h : Full T ξ) (h' : Full T' ξ) :
    Full (T ∩ T') ξ := by
  refine (Set.Finite.union h h').subset fun q hq => ?_
  by_cases h1 : iso ξ q.1 q.2 ∈ T
  · exact Or.inr fun h2 => hq ⟨h1, h2⟩
  · exact Or.inl h1

omit [LinearOrder L] in
private theorem Full.exists_mem {T : Set (Pt 𝓤)} {ξ : L} (h : Full T ξ) (E : Set L) :
    ∃ k, iso ξ E k ∈ T := by
  by_contra! h1
  refine infinite_univ (α := ℕ) (h.preimage (f := fun k => (E, k)) ?_ |>.subset fun k _ => h1 k)
  exact fun a _ b _ hab => congrArg Prod.snd hab

/-- The conditions at the points other than `x₀`. -/
private structure Good (T : Set (Pt 𝓤)) : Prop where
  low : ∀ ξ, low ξ ∈ T → Full T ξ
  edge : ∀ E h, edge E h ∈ T → ∃ α, ∀ ξ, α ≤ ξ → ξ ∈ E → ∀ k, iso ξ E k ∈ T

/-- The ordinals in a set. -/
private def trace (T : Set (Pt 𝓤)) : Set L := {ξ | low ξ ∈ T}

variable [Nonempty L]

private theorem good_univ : Good (univ : Set (Pt 𝓤)) :=
  ⟨fun ξ _ => by simp [Full], fun _ _ _ => ⟨Classical.arbitrary L, fun _ _ _ _ => mem_univ _⟩⟩

omit [Nonempty L] in
private theorem Good.inter {T T' : Set (Pt 𝓤)} (h : Good T) (h' : Good T') : Good (T ∩ T') where
  low ξ hξ := (h.low ξ hξ.1).inter (h'.low ξ hξ.2)
  edge E hE hm := by
    obtain ⟨α, hα⟩ := h.edge E hE hm.1
    obtain ⟨β, hβ⟩ := h'.edge E hE hm.2
    exact ⟨max α β, fun ξ hξ hξE k => ⟨hα ξ ((le_max_left _ _).trans hξ) hξE k,
      hβ ξ ((le_max_right _ _).trans hξ) hξE k⟩⟩

omit [Nonempty L] in
private theorem good_sUnion {𝒯 : Set (Set (Pt 𝓤))} (h : ∀ T ∈ 𝒯, Good T) : Good (⋃₀ 𝒯) where
  low ξ hξ := by
    obtain ⟨T, hT, hm⟩ := hξ
    exact ((h T hT).low ξ hm).mono fun E k hk => ⟨T, hT, hk⟩
  edge E hE hm := by
    obtain ⟨T, hT, hm⟩ := hm
    obtain ⟨α, hα⟩ := (h T hT).edge E hE hm
    exact ⟨α, fun ξ h1 h2 k => ⟨T, hT, hα ξ h1 h2 k⟩⟩

/-- The first topology. -/
@[instance_reducible]
private def top₁ (𝓤 : Ultrafilter L) : TopologicalSpace (Pt 𝓤) where
  IsOpen T := Good T ∧ (apex ∈ T → ∀ᶠ ξ in 𝓤, Full T ξ)
  isOpen_univ := ⟨good_univ, fun _ => Eventually.of_forall fun ξ => by simp [Full]⟩
  isOpen_inter T T' h h' := ⟨h.1.inter h'.1, fun hm => by
    filter_upwards [h.2 hm.1, h'.2 hm.2] with ξ h1 h2 using h1.inter h2⟩
  isOpen_sUnion 𝒯 h := ⟨good_sUnion fun T hT => (h T hT).1, fun ⟨T, hT, hm⟩ => by
    filter_upwards [(h T hT).2 hm] with ξ h1 using h1.mono fun E k hk => ⟨T, hT, hk⟩⟩

/-- The second topology. -/
@[instance_reducible]
private def top₂ (𝓤 : Ultrafilter L) : TopologicalSpace (Pt 𝓤) where
  IsOpen T := Good T ∧ (apex ∈ T → trace T ∈ 𝓤)
  isOpen_univ := ⟨good_univ, fun _ => univ_mem⟩
  isOpen_inter _ _ h h' := ⟨h.1.inter h'.1, fun hm => inter_mem (h.2 hm.1) (h'.2 hm.2)⟩
  isOpen_sUnion _ h := ⟨good_sUnion fun T hT => (h T hT).1, fun ⟨T, hT, hm⟩ =>
    mem_of_superset ((h T hT).2 hm) fun _ hξ => ⟨T, hT, hξ⟩⟩

private theorem isOpen₁ {T : Set (Pt 𝓤)} :
    IsOpen[top₁ 𝓤] T ↔ Good T ∧ (apex ∈ T → ∀ᶠ ξ in 𝓤, Full T ξ) := Iff.rfl

private theorem isOpen₂ {T : Set (Pt 𝓤)} :
    IsOpen[top₂ 𝓤] T ↔ Good T ∧ (apex ∈ T → trace T ∈ 𝓤) := Iff.rfl

private theorem isOpen₁_of_isOpen₂ {T : Set (Pt 𝓤)} (h : IsOpen[top₂ 𝓤] T) :
    IsOpen[top₁ 𝓤] T :=
  ⟨h.1, fun hm => mem_of_superset (h.2 hm) fun ξ hξ => h.1.low ξ hξ⟩

/-- The members of the chain. -/
private def piece (𝓤 : Ultrafilter L) (α : L) : Set (Pt 𝓤) := {p | ∀ ξ, p = low ξ → ξ < α}

omit [Nonempty L] in
private theorem lim_mem_piece {α ξ : L} : (low ξ : Pt 𝓤) ∈ piece 𝓤 α ↔ ξ < α :=
  ⟨fun h => h ξ rfl, fun h η hη => by cases hη; exact h⟩

omit [Nonempty L] in
private theorem mem_piece {α : L} {p : Pt 𝓤} (h : ∀ ξ, p ≠ low ξ) : p ∈ piece 𝓤 α :=
  fun ξ hξ => absurd hξ (h ξ)

omit [Nonempty L] in
private theorem piece_mono : Monotone (piece 𝓤) :=
  fun _ _ h _ hp ξ hξ => (hp ξ hξ).trans_le h

variable [NoMaxOrder L]

omit [Nonempty L] in
private theorem exists_piece (α : L) (p : Pt 𝓤) : ∃ β, α ≤ β ∧ p ∈ piece 𝓤 β := by
  by_cases h : ∃ ξ, p = low ξ
  · obtain ⟨ξ, rfl⟩ := h
    obtain ⟨β, hβ⟩ := exists_gt (max α ξ)
    exact ⟨β, (le_max_left _ _).trans hβ.le, lim_mem_piece.mpr ((le_max_right _ _).trans_lt hβ)⟩
  · push Not at h
    exact ⟨α, le_rfl, mem_piece h⟩

/-! ### The second topology is Hausdorff -/

section Hausdorff

variable (h𝓤 : (𝓤 : Filter L) ≤ atTop)
include h𝓤

omit [Nonempty L] in
private theorem compl_mem (ξ : L) : ({ξ}ᶜ : Set L) ∈ 𝓤 :=
  mem_of_superset (h𝓤 (Ioi_mem_atTop ξ)) fun _ h h' => (mem_Ioi.mp h).ne' h'

omit h𝓤 in
private theorem isOpen_compl_iso (ξ : L) (E : Set L) (k : ℕ) :
    IsOpen[top₂ 𝓤] ({iso ξ E k}ᶜ) := by
  refine ⟨⟨fun η _ => (finite_singleton (E, k)).subset ?_, fun F _ _ => ?_⟩, fun _ => ?_⟩
  · rintro ⟨F, j⟩ h
    have h1 : (iso η F j : Pt 𝓤) = iso ξ E k := not_not.mp h
    cases h1
    rfl
  · obtain ⟨α, hα⟩ := exists_gt ξ
    refine ⟨α, fun η hη _ j h => ?_⟩
    have h1 : (iso η F j : Pt 𝓤) = iso ξ E k := h
    cases h1
    exact (hα.trans_le hη).false
  · exact mem_of_superset univ_mem fun η _ h => by cases h

private theorem t2Space₂ : @T2Space (Pt 𝓤) (top₂ 𝓤) := by
  let : TopologicalSpace (Pt 𝓤) := top₂ 𝓤
  let O (U : Set L) : Set (Pt 𝓤) := {p | ∃ ξ ∈ U, p = low ξ ∨ ∃ E k, p = iso ξ E k}
  have hfull {U : Set L} {ξ : L} (h : ξ ∈ U) (T : Set (Pt 𝓤)) (hT : O U ⊆ T) : Full T ξ :=
    finite_empty.subset fun q hq => hq (hT ⟨ξ, h, Or.inr ⟨q.1, q.2, rfl⟩⟩)
  have hlim {U : Set L} {ξ : L} (h : low ξ ∈ O U) : ξ ∈ U := by
    obtain ⟨η, hη, h1 | ⟨E, k, h1⟩⟩ := h
    · cases h1; exact hη
    · cases h1
  have hiso {U : Set L} {ξ : L} {E : Set L} {k : ℕ} (h : iso ξ E k ∈ O U) : ξ ∈ U := by
    obtain ⟨η, hη, h1 | ⟨F, j, h1⟩⟩ := h
    · cases h1
    · cases h1; exact hη
  have hO (U : Set L) : IsOpen (O U) := by
    refine ⟨⟨fun ξ hξ => hfull (hlim hξ) _ subset_rfl, fun E h hE => ?_⟩, fun h => ?_⟩
    · obtain ⟨η, -, h1 | ⟨F, j, h1⟩⟩ := hE <;> cases h1
    · obtain ⟨η, -, h1 | ⟨F, j, h1⟩⟩ := h <;> cases h1
  have hW (U : Set L) (hU : U ∈ 𝓤) : IsOpen (insert apex (O U)) := by
    refine ⟨⟨fun ξ hξ => ?_, fun E h hE => ?_⟩, fun _ => ?_⟩
    · exact hfull (hlim (hξ.resolve_left fun h => by cases h)) _ (subset_insert _ _)
    · have h1 := hE.resolve_left fun h => by cases h
      obtain ⟨η, -, h1 | ⟨F, j, h1⟩⟩ := h1 <;> cases h1
    · exact mem_of_superset hU fun ξ hξ => Or.inr ⟨ξ, hξ, Or.inl rfl⟩
  let B (E : Set L) (hE : E ∉ 𝓤) (α : L) : Set (Pt 𝓤) :=
    {p | p = edge E hE ∨ ∃ ξ k, α ≤ ξ ∧ ξ ∈ E ∧ p = iso ξ E k}
  have hB (E : Set L) (hE : E ∉ 𝓤) (α : L) : IsOpen (B E hE α) := by
    refine ⟨⟨fun ξ hξ => ?_, fun F h hF => ?_⟩, fun h => ?_⟩
    · rcases hξ with h | ⟨η, k, -, -, h⟩ <;> cases h
    · rcases hF with h | ⟨η, k, -, -, h⟩
      · cases h
        exact ⟨α, fun ξ h1 h2 k => Or.inr ⟨ξ, k, h1, h2, rfl⟩⟩
      · cases h
    · rcases h with h | ⟨η, k, -, -, h⟩ <;> cases h
  have hsingle (ξ : L) (E : Set L) (k : ℕ) : IsOpen ({iso ξ E k} : Set (Pt 𝓤)) := by
    refine ⟨⟨fun η h => ?_, fun F h1 h => ?_⟩, fun h => ?_⟩ <;>
    · have h1 := mem_singleton_iff.mp h
      cases h1
  have hsep {ξ : L} {E : Set L} {k : ℕ} {q : Pt 𝓤} (h : q ≠ iso ξ E k) :
      SeparatedNhds {iso ξ E k} {q} :=
    ⟨{iso ξ E k}, {iso ξ E k}ᶜ, hsingle ξ E k, isOpen_compl_iso ξ E k, subset_rfl,
      singleton_subset_iff.mpr h, disjoint_compl_right⟩
  have hll {ξ η : L} (h : ξ ≠ η) : SeparatedNhds {(low ξ : Pt 𝓤)} {low η} := by
    refine ⟨O {ξ}, O {η}, hO _, hO _, singleton_subset_iff.mpr ⟨ξ, rfl, Or.inl rfl⟩,
      singleton_subset_iff.mpr ⟨η, rfl, Or.inl rfl⟩, disjoint_left.mpr fun p hp hp' => ?_⟩
    obtain ⟨a, ha, h1 | ⟨E, k, h1⟩⟩ := hp <;> subst h1
    · exact h ((mem_singleton_iff.mp ha).symm.trans (hlim hp'))
    · exact h ((mem_singleton_iff.mp ha).symm.trans (hiso hp'))
  have hle {ξ : L} {E : Set L} (hE : E ∉ 𝓤) : SeparatedNhds {(low ξ : Pt 𝓤)} {edge E hE} := by
    obtain ⟨α, hα⟩ := exists_gt ξ
    refine ⟨O {ξ}, B E hE α, hO _, hB _ _ _, singleton_subset_iff.mpr ⟨ξ, rfl, Or.inl rfl⟩,
      singleton_subset_iff.mpr (Or.inl rfl), disjoint_left.mpr fun p hp hp' => ?_⟩
    rcases hp' with h1 | ⟨η, k, h2, -, h1⟩ <;> subst h1
    · obtain ⟨a, -, h1 | ⟨E, k, h1⟩⟩ := hp <;> cases h1
    · rw [mem_singleton_iff.mp (hiso hp)] at h2
      exact (hα.trans_le h2).false
  have hla {ξ : L} : SeparatedNhds {(low ξ : Pt 𝓤)} {apex} := by
    refine ⟨O {ξ}, insert apex (O {ξ}ᶜ), hO _, hW _ (compl_mem h𝓤 ξ),
      singleton_subset_iff.mpr ⟨ξ, rfl, Or.inl rfl⟩, singleton_subset_iff.mpr (mem_insert _ _),
      disjoint_left.mpr fun p hp hp' => ?_⟩
    obtain ⟨a, ha, h1 | ⟨E, k, h1⟩⟩ := hp <;> subst h1
    · exact hlim (hp'.resolve_left fun h => by cases h) ha
    · exact hiso (hp'.resolve_left fun h => by cases h) ha
  have hee {E F : Set L} (hE : E ∉ 𝓤) (hF : F ∉ 𝓤) (h : E ≠ F) :
      SeparatedNhds {(edge E hE : Pt 𝓤)} {edge F hF} := by
    let a := Classical.arbitrary L
    refine ⟨B E hE a, B F hF a, hB _ _ _, hB _ _ _, singleton_subset_iff.mpr (Or.inl rfl),
      singleton_subset_iff.mpr (Or.inl rfl), disjoint_left.mpr fun p hp hp' => ?_⟩
    rcases hp with h1 | ⟨η, k, -, -, h1⟩ <;> subst h1 <;>
      rcases hp' with h1 | ⟨η, k, -, -, h1⟩ <;> cases h1 <;> exact h rfl
  have hea {E : Set L} (hE : E ∉ 𝓤) : SeparatedNhds {(edge E hE : Pt 𝓤)} {apex} := by
    let a := Classical.arbitrary L
    refine ⟨B E hE a, insert apex (O Eᶜ), hB _ _ _, hW _ (Ultrafilter.compl_mem_iff_notMem.mpr hE),
      singleton_subset_iff.mpr (Or.inl rfl), singleton_subset_iff.mpr (mem_insert _ _),
      disjoint_left.mpr fun p hp hp' => ?_⟩
    rcases hp with h1 | ⟨η, k, -, h2, h1⟩ <;> subst h1
    · rcases hp' with h1 | ⟨η, -, h1 | ⟨F, j, h1⟩⟩ <;> cases h1
    · exact hiso (hp'.resolve_left fun h => by cases h) h2
  have key : ∀ p q : Pt 𝓤, p ≠ q → SeparatedNhds {p} {q}
    | iso ξ E k, q, h => hsep h.symm
    | p, iso ξ E k, h => (hsep h).symm
    | low ξ, low η, h => hll fun h1 => h (congrArg low h1)
    | low ξ, edge E hE, _ => hle hE
    | edge E hE, low ξ, _ => (hle hE).symm
    | low ξ, apex, _ => hla
    | apex, low ξ, _ => hla.symm
    | edge E hE, edge F hF, h => hee hE hF fun h1 => h (by subst h1; rfl)
    | edge E hE, apex, _ => hea hE
    | apex, edge E hE, _ => (hea hE).symm
    | apex, apex, h => absurd rfl h
  refine ⟨fun p q h => ?_⟩
  obtain ⟨u, v, hu, hv, hpu, hqv, huv⟩ := key p q h
  exact ⟨u, v, hu, hv, hpu rfl, hqv rfl, huv⟩

omit [NoMaxOrder L] h𝓤 in
private theorem top₁_le_top₂ : top₁ 𝓤 ≤ top₂ 𝓤 := fun _ h => isOpen₁_of_isOpen₂ h

private theorem t2Space₁ : @T2Space (Pt 𝓤) (top₁ 𝓤) :=
  @T2Space.of_injective_continuous _ _ (top₁ 𝓤) (top₂ 𝓤) (t2Space₂ h𝓤) id Function.injective_id
    (continuous_id_iff_le.mpr top₁_le_top₂)

omit [NoMaxOrder L] in
private theorem induced_top₂ (α : L) :
    TopologicalSpace.induced ((↑) : piece 𝓤 α → Pt 𝓤) (top₂ 𝓤) =
      TopologicalSpace.induced ((↑) : piece 𝓤 α → Pt 𝓤) (top₁ 𝓤) := by
  refine le_antisymm ?_ (induced_mono top₁_le_top₂)
  rintro _ ⟨W, hW, rfl⟩
  refine ⟨W ∪ {p | ∃ ξ, p = low ξ ∧ α ≤ ξ ∧ Full W ξ}, ⟨⟨fun ξ hξ => ?_, fun E hE hm => ?_⟩,
    fun hm => ?_⟩, ?_⟩
  · refine Full.mono (T := W) ?_ fun E k h => Or.inl h
    rcases hξ with h | ⟨η, h, -, h1⟩
    · exact hW.1.low ξ h
    · cases h
      exact h1
  · rcases hm with h | ⟨η, h, -⟩
    · obtain ⟨β, hβ⟩ := hW.1.edge E hE h
      exact ⟨β, fun ξ h1 h2 k => Or.inl (hβ ξ h1 h2 k)⟩
    · cases h
  · rcases hm with h | ⟨η, h, -⟩
    · filter_upwards [hW.2 h, h𝓤 (Ici_mem_atTop α)] with ξ h1 h2
      exact Or.inr ⟨ξ, rfl, h2, h1⟩
    · cases h
  · ext ⟨p, hp⟩
    refine ⟨fun h => h.resolve_right ?_, Or.inl⟩
    rintro ⟨ξ, h1, h2, -⟩
    exact (hp ξ h1).not_ge h2

omit [NoMaxOrder L] h𝓤 in
private theorem isOpen_compl_range : IsOpen[top₁ 𝓤] ((range low)ᶜ : Set (Pt 𝓤)) := by
  refine ⟨⟨fun ξ h => absurd ⟨ξ, rfl⟩ h, fun E _ _ => ⟨Classical.arbitrary L, ?_⟩⟩, fun _ => ?_⟩
  · rintro ξ - - k ⟨η, h⟩
    cases h
  · refine Eventually.of_forall fun ξ => finite_empty.subset fun q hq => hq ?_
    rintro ⟨η, h⟩
    cases h

omit [NoMaxOrder L] h𝓤 in
private theorem top₁_ne_top₂ : top₁ 𝓤 ≠ top₂ 𝓤 := by
  intro h
  have h1 : IsOpen[top₂ 𝓤] ((range low)ᶜ : Set (Pt 𝓤)) := h ▸ isOpen_compl_range
  have h2 := h1.2 (by rintro ⟨η, h⟩; cases h)
  refine 𝓤.empty_notMem (mem_of_superset h2 fun ξ hξ => hξ ⟨ξ, rfl⟩)

/-! ### There are no other compatible Hausdorff topologies -/

/-- The topology agrees with the first one on the members of the chain. -/
private def Agrees (t : TopologicalSpace (Pt 𝓤)) : Prop :=
  ∀ α : L, TopologicalSpace.induced ((↑) : piece 𝓤 α → Pt 𝓤) t =
    TopologicalSpace.induced ((↑) : piece 𝓤 α → Pt 𝓤) (top₁ 𝓤)

omit h𝓤 [NoMaxOrder L] in
private theorem exists_isOpen {t : TopologicalSpace (Pt 𝓤)} (ht : Agrees t)
    {W : Set (Pt 𝓤)} (hW : IsOpen[top₁ 𝓤] W) (α : L) :
    ∃ T, IsOpen[t] T ∧ ∀ p ∈ piece 𝓤 α, p ∈ T ↔ p ∈ W := by
  have h : IsOpen[TopologicalSpace.induced ((↑) : piece 𝓤 α → Pt 𝓤) t] ((↑) ⁻¹' W) :=
    (ht α).symm ▸ ⟨W, hW, rfl⟩
  obtain ⟨T, hT, h1⟩ := h
  exact ⟨T, hT, fun p hp => Set.ext_iff.mp h1 ⟨p, hp⟩⟩

omit h𝓤 in
private theorem isOpen₁_of_isOpen {t : TopologicalSpace (Pt 𝓤)} (ht : Agrees t)
    {T : Set (Pt 𝓤)} (hT : IsOpen[t] T) : IsOpen[top₁ 𝓤] T := by
  have key (α : L) : ∃ W, IsOpen[top₁ 𝓤] W ∧ ∀ p ∈ piece 𝓤 α, p ∈ W ↔ p ∈ T := by
    have h : IsOpen[TopologicalSpace.induced ((↑) : piece 𝓤 α → Pt 𝓤) (top₁ 𝓤)] ((↑) ⁻¹' T) :=
      (ht α) ▸ ⟨T, hT, rfl⟩
    obtain ⟨W, hW, h1⟩ := h
    exact ⟨W, hW, fun p hp => Set.ext_iff.mp h1 ⟨p, hp⟩⟩
  have hiso {α ξ : L} {E : Set L} {k : ℕ} : (iso ξ E k : Pt 𝓤) ∈ piece 𝓤 α :=
    mem_piece fun η h => by cases h
  refine ⟨⟨fun ξ hξ => ?_, fun E hE hm => ?_⟩, fun hm => ?_⟩
  · obtain ⟨α, hα⟩ := exists_gt ξ
    obtain ⟨W, hW, h⟩ := key α
    exact (hW.1.low ξ ((h _ (lim_mem_piece.mpr hα)).mpr hξ)).mono fun E k => (h _ hiso).mp
  · obtain ⟨W, hW, h⟩ := key (Classical.arbitrary L)
    obtain ⟨β, hβ⟩ := hW.1.edge E hE ((h _ (mem_piece fun η h => by cases h)).mpr hm)
    exact ⟨β, fun ξ h1 h2 k => (h _ hiso).mp (hβ ξ h1 h2 k)⟩
  · obtain ⟨W, hW, h⟩ := key (Classical.arbitrary L)
    filter_upwards [hW.2 ((h _ (mem_piece fun η h => by cases h)).mpr hm)] with ξ h1
    exact h1.mono fun E k => (h _ hiso).mp

omit h𝓤 [NoMaxOrder L] in
private theorem exists_subset {t : TopologicalSpace (Pt 𝓤)} (ht : Agrees t)
    {p : Pt 𝓤} {T W : Set (Pt 𝓤)} (hT : IsOpen[t] T) (hp : p ∈ T)
    {α : L} (hα : ∀ ξ, α ≤ ξ → low ξ ∉ T) (hW : IsOpen[top₁ 𝓤] W) (hpW : p ∈ W) :
    ∃ O ⊆ W, IsOpen[t] O ∧ p ∈ O := by
  have hTα : T ⊆ piece 𝓤 α := by
    rintro _ hq ξ rfl
    exact not_le.mp fun h => hα ξ h hq
  obtain ⟨O, hO, h⟩ := exists_isOpen ht hW α
  exact ⟨T ∩ O, fun q hq => (h q (hTα hq.1)).mp hq.2, @IsOpen.inter _ t _ _ hT hO,
    hp, (h p (hTα hp)).mpr hpW⟩

omit h𝓤 in
private theorem eq_apex {t : TopologicalSpace (Pt 𝓤)} (ht : Agrees t)
    (ht2 : @T2Space (Pt 𝓤) t) {p : Pt 𝓤}
    (hp : ∀ T, IsOpen[t] T → p ∈ T → ∀ α, ∃ ξ, α ≤ ξ ∧ low ξ ∈ T) :
    p = apex ∧ (∀ T, IsOpen[t] T → p ∈ T → trace T ∈ 𝓤) ∧
      ∀ U ∈ 𝓤, ∃ T, IsOpen[t] T ∧ p ∈ T ∧ ∃ α, ∀ ξ, α ≤ ξ → low ξ ∈ T → ξ ∈ U := by
  let 𝓕 : Filter L := comap low (@nhds _ t p) ⊓ atTop
  have hbasis {s : Set L} (hs : s ∈ 𝓕) :
      ∃ T, IsOpen[t] T ∧ p ∈ T ∧ ∃ α, ∀ ξ, α ≤ ξ → low ξ ∈ T → ξ ∈ s := by
    obtain ⟨s₁, ⟨T₁, hT₁, h₁⟩, s₂, h₂, rfl⟩ := mem_inf_iff.mp hs
    obtain ⟨T, hT, hTo, hpT⟩ := (@mem_nhds_iff _ t _ _).mp hT₁
    obtain ⟨α, hα⟩ := mem_atTop_sets.mp h₂
    exact ⟨T, hTo, hpT, α, fun ξ h1 h2 => ⟨h₁ (hT h2), hα ξ h1⟩⟩
  have hmem {T : Set (Pt 𝓤)} (hT : IsOpen[t] T) (hpT : p ∈ T) : trace T ∈ 𝓕 :=
    mem_inf_of_left (preimage_mem_comap (@IsOpen.mem_nhds _ t _ _ hT hpT))
  have hne : 𝓕.NeBot := by
    refine forall_mem_nonempty_iff_neBot.mp fun s hs => ?_
    obtain ⟨T, hT, hpT, α, hα⟩ := hbasis hs
    obtain ⟨ξ, h1, h2⟩ := hp T hT hpT α
    exact ⟨ξ, hα ξ h1 h2⟩
  have ha {𝓥 : Ultrafilter L} (h𝓥 : (𝓥 : Filter L) ≤ 𝓕) {E : Set L} (hE : E ∈ 𝓥)
      (hE' : E ∉ 𝓤) : p = edge E hE' := by
    by_contra hpe
    obtain ⟨T, T₁, hT, hT₁, hpT, he, hd⟩ := @t2_separation _ t ht2 _ _ hpe
    obtain ⟨α, hα⟩ := (isOpen₁_of_isOpen ht hT₁).1.edge E hE' he
    obtain ⟨ξ, ⟨h1, h2⟩, h3⟩ := 𝓥.nonempty_of_mem
      (inter_mem (inter_mem (h𝓥 (hmem hT hpT)) hE) (h𝓥 (mem_inf_of_right (Ici_mem_atTop α))))
    obtain ⟨k, hk⟩ := ((isOpen₁_of_isOpen ht hT).1.low ξ h1).exists_mem E
    exact disjoint_left.mp hd hk (hα ξ h3 h2 k)
  have hu {𝓥 : Ultrafilter L} (h𝓥 : (𝓥 : Filter L) ≤ 𝓕) : 𝓥 = 𝓤 := by
    by_contra h
    obtain ⟨E, hE, hE'⟩ : ∃ E ∈ 𝓥, E ∉ 𝓤 := by
      by_contra! h1
      exact h (Ultrafilter.coe_injective (𝓥.unique h1).symm)
    obtain ⟨ξ, hξ⟩ := 𝓥.nonempty_of_mem hE
    have h1 : E ∩ {ξ}ᶜ ∈ 𝓥 := inter_mem hE (compl_mem (h𝓥.trans inf_le_right) ξ)
    have h2 : E ∩ {ξ}ᶜ ∉ 𝓤 := fun h2 => hE' (mem_of_superset h2 inter_subset_left)
    have h3 := (ha h𝓥 hE hE').symm.trans (ha h𝓥 h1 h2)
    injection h3 with h3
    have h4 := h3 ▸ hξ
    exact h4.2 rfl
  have hle : (𝓤 : Filter L) ≤ 𝓕 := by
    have h := Ultrafilter.of_le 𝓕
    rwa [hu h] at h
  have hge : 𝓕 ≤ 𝓤 := le_iff_ultrafilter.mpr fun 𝓥 h => by rw [hu h]
  refine ⟨?_, fun T hT hpT => hle (hmem hT hpT), fun U hU => hbasis (hge hU)⟩
  by_contra hpa
  obtain ⟨T, T₁, hT, hT₁, hpT, he, hd⟩ := @t2_separation _ t ht2 _ _ hpa
  obtain ⟨ξ, h1, h2⟩ := 𝓤.nonempty_of_mem
    (inter_mem (hle (hmem hT hpT)) ((isOpen₁_of_isOpen ht hT₁).2 he))
  obtain ⟨k, hk⟩ := (((isOpen₁_of_isOpen ht hT).1.low ξ h1).inter h2).exists_mem ∅
  exact disjoint_left.mp hd hk.1 hk.2

omit h𝓤 in
private theorem eq_or_eq {t : TopologicalSpace (Pt 𝓤)} (ht : Agrees t)
    (ht2 : @T2Space (Pt 𝓤) t) : t = top₁ 𝓤 ∨ t = top₂ 𝓤 := by
  have hpt {p : Pt 𝓤} (hp : p ≠ apex) {W : Set (Pt 𝓤)} (hW : IsOpen[top₁ 𝓤] W) (hpW : p ∈ W) :
      ∃ O ⊆ W, IsOpen[t] O ∧ p ∈ O := by
    by_contra h
    refine hp (eq_apex ht ht2 fun T hT hpT α => ?_).1
    by_contra! h1
    exact h (exists_subset ht hT hpT h1 hW hpW)
  by_cases ha : ∀ T, IsOpen[t] T → apex ∈ T → ∀ α, ∃ ξ, α ≤ ξ ∧ low ξ ∈ T
  · right
    obtain ⟨-, h1, h2⟩ := eq_apex ht ht2 ha
    refine le_antisymm (fun W hW => ?_) fun T hT => ⟨(isOpen₁_of_isOpen ht hT).1, h1 T hT⟩
    refine (@isOpen_iff_forall_mem_open _ t W).mpr fun p hp => ?_
    by_cases hpa : p = apex
    · subst hpa
      obtain ⟨T₁, hT₁, ha₁, α, hα⟩ := h2 _ (hW.2 hp)
      have hW' := @IsOpen.inter _ (top₁ 𝓤) _ _ (isOpen₁_of_isOpen₂ hW) (isOpen_compl_range)
      obtain ⟨T₂, hT₂, h3⟩ := exists_isOpen ht hW' α
      refine ⟨T₁ ∩ T₂, fun q hq => ?_, @IsOpen.inter _ t _ _ hT₁ hT₂, ha₁,
        (h3 _ (mem_piece fun η h => by cases h)).mpr ⟨hp, by rintro ⟨η, h⟩; cases h⟩⟩
      by_cases hqα : q ∈ piece 𝓤 α
      · exact ((h3 q hqα).mp hq.2).1
      · have h4 : ∃ ξ, q = low ξ ∧ α ≤ ξ := by
          by_contra! h4
          exact hqα h4
        obtain ⟨ξ, rfl, h5⟩ := h4
        exact hα ξ h5 hq.1
    · exact hpt hpa (isOpen₁_of_isOpen₂ hW) hp
  · left
    push Not at ha
    obtain ⟨T, hT, haT, α, hα⟩ := ha
    refine le_antisymm (fun W hW => ?_) fun T hT => isOpen₁_of_isOpen ht hT
    refine (@isOpen_iff_forall_mem_open _ t W).mpr fun p hp => ?_
    by_cases hpa : p = apex
    · subst hpa
      exact exists_subset ht hT haT hα hW hp
    · exact hpt hpa hW hp

end Hausdorff

end

/-- **TBE-OP-4647.** There are an increasing `ω₁`-sequence of Hausdorff spaces, each a subspace of
the later ones, and exactly two Hausdorff topologies on the union that induce the given topologies
on all members of the sequence. -/
theorem op4647 : PearlTopologyProceedings1.PearlQQ03ChainHausdorffExactlyTwoCompatibleTops := by
  let L : Type := (ℵ₁ : Cardinal.{0}).ord.ToType
  have : NoMaxOrder L := Cardinal.noMaxOrder (Cardinal.aleph0_le_aleph 1)
  have : Nonempty L := by
    have h : (ℵ₁ : Cardinal.{0}).ord ≠ 0 := by
      simpa using (Ordinal.omega_pos 1).ne'
    exact Ordinal.nonempty_toType_iff.mpr h
  let 𝓤 : Ultrafilter L := Ultrafilter.of atTop
  have h𝓤 : (𝓤 : Filter L) ≤ atTop := Ultrafilter.of_le _
  let e : Set.Iio (ℵ₁ : Cardinal.{0}).ord ≃o L := Ordinal.ToType.mk
  have hmono : Monotone fun α => piece 𝓤 (e α) := fun _ _ h => piece_mono (e.monotone h)
  have h2 := t2Space₁ h𝓤
  refine ⟨ℵ₁, Pt 𝓤, fun α => piece 𝓤 (e α),
    fun α => TopologicalSpace.induced (↑) (top₁ 𝓤), hmono, Cardinal.aleph0_lt_aleph_one,
    Cardinal.isRegular_aleph_one.cof_ord, ?_, fun α => ?_, fun α β h => ?_, top₁ 𝓤, top₂ 𝓤,
    top₁_ne_top₂, ⟨h2, fun α => ?_⟩, ⟨t2Space₂ h𝓤, fun α => ?_⟩, fun t ht => ?_⟩
  · refine eq_univ_of_forall fun p => ?_
    obtain ⟨β, -, hβ⟩ := exists_piece (Classical.arbitrary L) p
    exact mem_iUnion.mpr ⟨e.symm β, by simpa using hβ⟩
  · exact @T2Space.of_injective_continuous _ _ (_) (top₁ 𝓤) h2 _ Subtype.val_injective
      continuous_induced_dom
  · exact @IsInducing.mk _ _ (_) (_) _ (by rw [induced_compose]; rfl)
  · exact @IsInducing.mk _ _ (_) (_) _ rfl
  · exact @IsInducing.mk _ _ (_) (_) _ (induced_top₂ h𝓤 _).symm
  · refine eq_or_eq (fun α => ?_) ht.1
    obtain ⟨β, rfl⟩ := e.surjective α
    exact (@IsInducing.eq_induced _ _ (_) (_) _ (ht.2 β)).symm

end TopologyByExample.OpenProblems.Resolved.ChainTopologies
