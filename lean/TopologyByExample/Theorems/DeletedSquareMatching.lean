/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Data.Set.Pairwise.Lattice
import Mathlib.Order.Zorn

/-!
# Accumulation of matchings in the deleted square

For each row of a function let the usual value be its value in a distinguished
column. Given countably many exceptions per row, a condition on uncountable
matchings suffices to confine all exceptions on the dense array to countably many
columns. One open neighbourhood of the target diagonal at a time, take a maximal
matching of exceptional entries such that between any two matched entries at
least one cross entry has its usual value.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was extracted and generalised by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.DeletedSquare

variable {X D : Type} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]

/-- For each uncountable matching of points indexed by `D`, infinitely many pairs enter
every neighbourhood of some point off the diagonal. -/
def MatchingsAccumulate (j : D → X) : Prop :=
  ∀ (ι : Type) [Uncountable ι] (x y : ι → D), Injective x → Injective y →
    (∀ i, x i ≠ y i) → ∃ a b : X, a ≠ b ∧
      ∀ U ∈ 𝓝 (a, b), {i | (j (x i), j (y i)) ∈ U}.Infinite

/-- At the limit of the cocountable filter, a Gδ value has countably many exceptions. -/
theorem thin_values {p : X} (ht : Tendsto (id : X → X) cocountable (𝓝 p))
    {g : X → Y} (hg : ContinuousAt g p) (hδ : IsGδ ({g p} : Set Y)) :
    {x | g x ≠ g p}.Countable := by
  have ht' : Tendsto g cocountable (𝓝 (g p)) := hg.tendsto.comp ht
  obtain ⟨U, ho, hU⟩ := hδ.eq_iInter_nat
  have small (n : ℕ) : ((g ⁻¹' U n)ᶜ).Countable :=
    mem_cocountable.mp (ht' ((ho n).mem_nhds (mem_iInter.mp (hU ▸ mem_singleton (g p)) n)))
  apply (countable_iUnion small).mono
  intro x hx
  by_contra hn
  apply hx
  change g x ∈ ({g p} : Set Y)
  rw [hU]
  exact mem_iInter.mpr fun n ↦ by_contra fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩)

private theorem cover_one {j : D → X} (hm : MatchingsAccumulate j)
    (F : X → X → Y) (h : D → Y)
    (hr : ∀ x, {y | F (j x) (j y) ≠ h x}.Countable)
    (hc : ∀ a b, a ≠ b → ContinuousAt (uncurry F) (a, b))
    (G : Set (Y × Y)) (ho : IsOpen G) (hG : diagonal Y ⊆ G) :
    ∃ t : Set D, t.Countable ∧ ∀ x y, y ∉ t → x ≠ y → (F (j x) (j y), h x) ∈ G := by
  let f (x y : D) := F (j x) (j y)
  let E := {p : D × D // p.1 ≠ p.2 ∧ (f p.1 p.2, h p.1) ∉ G}
  let R (p q : E) := p.val.1 ≠ q.val.1 ∧ p.val.2 ≠ q.val.2 ∧
    (f p.val.1 q.val.2 = h p.val.1 ∨ f q.val.1 p.val.2 = h q.val.1)
  obtain ⟨M, hM⟩ := zorn_subset {M : Set E | M.Pairwise R} fun c hc hchain ↦
    ⟨⋃₀ c, (pairwise_sUnion hchain.directedOn).2 (fun _ hu ↦ hc hu),
      fun _ hu ↦ subset_sUnion_of_mem hu⟩
  have pair : M.Pairwise R := hM.1
  let x : M → D := fun i ↦ i.val.val.1
  let y : M → D := fun i ↦ i.val.val.2
  have rel (i k : M) (hne : i ≠ k) : R i.val k.val :=
    pair i.property k.property (mt Subtype.ext hne)
  have count : Countable M := by
    by_contra hunc
    let : Uncountable M := ⟨hunc⟩
    have hx : Injective x := fun i k he ↦ by_contra fun hn ↦ (rel i k hn).1 he
    have hy : Injective y := fun i k he ↦ by_contra fun hn ↦ (rel i k hn).2.1 he
    obtain ⟨a, b, hab, hi⟩ := hm M x y hx hy fun i ↦ i.val.property.1
    obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp
      (ho.mem_nhds (hG (mem_diagonal (F a b))))
    obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp
      ((hc a b hab).preimage_mem_nhds (inter_mem hu hv))
    obtain ⟨i, hi, k, hk, hne⟩ := (hi (A ×ˢ B) (prod_mem_nhds ha hb)).nontrivial
    have bad (p q : M) (hp : (j (x p), j (y p)) ∈ A ×ˢ B) (hq : j (y q) ∈ B)
        (he : f (x p) (y q) = h (x p)) : False := by
      have hg : (f (x p) (y p), f (x p) (y q)) ∈ G :=
        hsub ⟨(hs hp).1, (hs (a := (j (x p), j (y q))) ⟨hp.1, hq⟩).2⟩
      rw [he] at hg
      exact p.val.property.2 hg
    exact (rel i k hne).2.2.elim (bad i k hi hk.2) (bad k i hk hi.2)
  refine ⟨range y ∪ ⋃ i, {z | f (x i) z ≠ h (x i)},
    (countable_range y).union (countable_iUnion fun i ↦ hr (x i)), ?_⟩
  intro u v hv huv
  have he (i : M) : f (x i) v = h (x i) :=
    by_contra fun hn ↦ hv (.inr (mem_iUnion.mpr ⟨i, hn⟩))
  by_contra hlarge
  have hu : u ∉ range x := by
    rintro ⟨i, rfl⟩
    exact hlarge (hG (he i))
  let p : E := ⟨(u, v), huv, hlarge⟩
  have hp : p ∈ M := hM.mem_of_prop_insert (pair.insert fun q hq _ ↦ by
    let i : M := ⟨q, hq⟩
    have h₁ : u ≠ x i := fun e ↦ hu ⟨i, e.symm⟩
    have h₂ : v ≠ y i := fun e ↦ hv (.inl ⟨i, e.symm⟩)
    exact ⟨⟨h₁, h₂, .inr (he i)⟩, h₁.symm, h₂.symm, .inl (he i)⟩)
  exact hu ⟨⟨p, hp⟩, rfl⟩

/-- If every row has countably many exceptions and matchings accumulate, the columns
containing off-diagonal exceptions form a countable set. -/
theorem MatchingsAccumulate.countable_cover {j : D → X} (hm : MatchingsAccumulate j)
    (hδ : IsGδ (diagonal Y)) (F : X → X → Y) (h : D → Y)
    (hr : ∀ x, {y | F (j x) (j y) ≠ h x}.Countable)
    (hc : ∀ a b, a ≠ b → ContinuousAt (uncurry F) (a, b)) :
    ∃ t : Set D, t.Countable ∧ ∀ x y, y ∉ t → x ≠ y → F (j x) (j y) = h x := by
  obtain ⟨G, ho, hG⟩ := hδ.eq_iInter_nat
  choose t ht he using fun n ↦ cover_one hm F h hr hc (G n) (ho n)
    (hG.symm ▸ iInter_subset G n)
  refine ⟨⋃ n, t n, countable_iUnion ht, fun x y hy hxy ↦ ?_⟩
  change (F (j x) (j y), h x) ∈ diagonal Y
  rw [hG]
  exact mem_iInter.mpr fun n ↦ he n x y (fun h ↦ hy (mem_iUnion.mpr ⟨n, h⟩)) hxy

end TopologyByExample.DeletedSquare
