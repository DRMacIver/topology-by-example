/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Spaces.LongRay

/-!
# A sequence of countably compact rays with the lower set topology

Take a sequence of clopen copies of the open long ray with the topology of lower sets, and one
further point whose neighbourhoods contain all but finitely many copies. Countable sets are bounded
above in the long ray, so every countable open cover of a copy has a member containing the copy.
The copies are not compact, so the additional point has no compact neighbourhood. Two separated
sets never meet the same copy, which gives disjoint open neighbourhoods.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.LowerRaySequence

/-- The underlying set. -/
private def Y : Type := Option (ℕ × OpenLongRay)

private def pt (n : ℕ) (a : OpenLongRay) : Y := some (n, a)

private def top : Y := none

private theorem cases_Y {P : Y → Prop} (h : P top) (h' : ∀ n a, P (pt n a)) (y : Y) : P y := by
  rcases y with _ | ⟨n, a⟩
  · exact h
  · exact h' n a

private theorem pt_ne_top (n : ℕ) (a : OpenLongRay) : pt n a ≠ top := Option.some_ne_none _

private theorem pt_inj {m n : ℕ} {a b : OpenLongRay} (h : pt m a = pt n b) : m = n ∧ a = b := by
  have := Option.some.inj h
  exact ⟨congrArg Prod.fst this, congrArg Prod.snd this⟩

private instance : TopologicalSpace Y where
  IsOpen U := (∀ n a b, a ≤ b → pt n b ∈ U → pt n a ∈ U) ∧
    (top ∈ U → ∃ k, ∀ n, k ≤ n → ∀ a, pt n a ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro U V ⟨h1, h2⟩ ⟨h3, h4⟩
    refine ⟨fun n a b hab h ↦ ⟨h1 n a b hab h.1, h3 n a b hab h.2⟩, fun h ↦ ?_⟩
    obtain ⟨k, hk⟩ := h2 h.1
    obtain ⟨l, hl⟩ := h4 h.2
    exact ⟨max k l, fun n hn a ↦ ⟨hk n (le_of_max_le_left hn) a, hl n (le_of_max_le_right hn) a⟩⟩
  isOpen_sUnion := by
    intro S hS
    refine ⟨fun n a b hab ⟨U, hU, h⟩ ↦ ⟨U, hU, (hS U hU).1 n a b hab h⟩, fun ⟨U, hU, h⟩ ↦ ?_⟩
    obtain ⟨k, hk⟩ := (hS U hU).2 h
    exact ⟨k, fun n hn a ↦ ⟨U, hU, hk n hn a⟩⟩

private theorem isOpen_iff {U : Set Y} : IsOpen U ↔
    (∀ n a b, a ≤ b → pt n b ∈ U → pt n a ∈ U) ∧
      (top ∈ U → ∃ k, ∀ n, k ≤ n → ∀ a, pt n a ∈ U) := Iff.rfl

private theorem mem_closure_of_le {S : Set Y} {n : ℕ} {a b : OpenLongRay} (hab : a ≤ b)
    (h : pt n a ∈ S) : pt n b ∈ closure S :=
  mem_closure_iff.2 fun _ hU hb ↦ ⟨_, (isOpen_iff.1 hU).1 n a b hab hb, h⟩

/-- The neighbourhood of `S` used against `T`. -/
private def hull (S T : Set Y) : Set Y :=
  {y | (y = top ∧ top ∈ S) ∨ ∃ n a, y = pt n a ∧
    ((∃ b, pt n b ∈ S) ∨ (top ∈ S ∧ ∀ m, n ≤ m → ∀ b, pt m b ∉ T))}

private theorem subset_hull (S T : Set Y) : S ⊆ hull S T := by
  intro y
  refine cases_Y (P := fun y ↦ y ∈ S → y ∈ hull S T) (fun h ↦ .inl ⟨rfl, h⟩)
    (fun n a h ↦ .inr ⟨n, a, rfl, .inl ⟨a, h⟩⟩) y

private theorem pt_mem_hull {S T : Set Y} {n : ℕ} {a : OpenLongRay} : pt n a ∈ hull S T ↔
    (∃ b, pt n b ∈ S) ∨ (top ∈ S ∧ ∀ m, n ≤ m → ∀ b, pt m b ∉ T) := by
  constructor
  · rintro (⟨h, _⟩ | ⟨m, b, h, h'⟩)
    · exact (pt_ne_top n a h).elim
    · obtain ⟨rfl, _⟩ := pt_inj h
      exact h'
  · exact fun h ↦ .inr ⟨n, a, rfl, h⟩

private theorem top_mem_hull {S T : Set Y} : top ∈ hull S T ↔ top ∈ S := by
  constructor
  · rintro (⟨_, h⟩ | ⟨m, b, h, _⟩)
    · exact h
    · exact (pt_ne_top m b h.symm).elim
  · exact fun h ↦ .inl ⟨rfl, h⟩

private theorem isOpen_hull {S T : Set Y} (h : Disjoint S (closure T)) : IsOpen (hull S T) := by
  refine isOpen_iff.2 ⟨fun n a b _ hb ↦ ?_, fun ht ↦ ?_⟩
  · rw [pt_mem_hull] at hb ⊢
    exact hb
  · have hS := top_mem_hull.1 ht
    have h1 : top ∈ (closure T)ᶜ := disjoint_left.1 h hS
    obtain ⟨k, hk⟩ := (isOpen_iff.1 isClosed_closure.isOpen_compl).2 h1
    exact ⟨k, fun n hn a ↦ pt_mem_hull.2 (.inr ⟨hS, fun m hm b hb ↦
      hk m (hn.trans hm) b (subset_closure hb)⟩)⟩

private theorem disjoint_hull {S T : Set Y} (h1 : Disjoint (closure S) T)
    (h2 : Disjoint S (closure T)) : Disjoint (hull S T) (hull T S) := by
  rw [disjoint_left]
  intro y
  refine cases_Y (P := fun y ↦ y ∈ hull S T → y ∉ hull T S) ?_ ?_ y
  · rw [top_mem_hull, top_mem_hull]
    exact fun h h' ↦ disjoint_left.1 h2 h (subset_closure h')
  · intro n a
    rw [pt_mem_hull, pt_mem_hull]
    rintro (⟨b, hb⟩ | ⟨hS, hb⟩) (⟨c, hc⟩ | ⟨hT, hc⟩)
    · rcases le_total b c with h | h
      · exact disjoint_left.1 h1 (mem_closure_of_le h hb) hc
      · exact disjoint_left.1 h2 hb (mem_closure_of_le h hc)
    · exact hc n le_rfl b hb
    · exact hb n le_rfl c hc
    · exact disjoint_left.1 h2 hS (subset_closure hT)

private instance : CompletelyNormalSpace Y := by
  refine ⟨fun S T h1 h2 ↦ ?_⟩
  exact SeparatedNhds.disjoint_nhdsSet ⟨hull S T, hull T S, isOpen_hull h2, isOpen_hull h1.symm,
    subset_hull S T, subset_hull T S, disjoint_hull h1 h2⟩

private instance : SeparableSpace Y := by
  refine ⟨insert top (range fun z : ℕ × ℕ ↦ pt z.1 (OpenLongRay.r z.2)),
    (countable_range _).insert _, fun y ↦ ?_⟩
  refine cases_Y (P := fun y ↦ y ∈ closure _) (subset_closure (mem_insert _ _)) (fun n a ↦ ?_) y
  obtain ⟨m, hm⟩ := OpenLongRay.exists_r_lt a
  exact mem_closure_of_le hm.le (.inr ⟨(n, m), rfl⟩)

private instance : CountablyCompactSpace Y := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_countable_open_cover]
  intro U hU hcov
  have hblock : ∀ n, ∃ i, ∀ a, pt n a ∈ U i := by
    intro n
    by_contra! h
    choose x hx using h
    obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (countable_range x)
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (pt n u)))
    exact hx i ((isOpen_iff.1 (hU i)).1 n _ _ (hu (mem_range_self i)) hi)
  choose f hf using hblock
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (mem_univ top))
  obtain ⟨k, hk⟩ := (isOpen_iff.1 (hU j)).2 hj
  classical
  refine ⟨insert j ((Finset.range k).image f), fun y _ ↦ ?_⟩
  refine cases_Y (P := fun y ↦ y ∈ _) ?_ (fun n a ↦ ?_) y
  · exact mem_biUnion (Finset.mem_insert_self _ _) hj
  · rcases lt_or_ge n k with h | h
    · exact mem_biUnion (Finset.mem_insert_of_mem
        (Finset.mem_image_of_mem f (Finset.mem_range.2 h))) (hf n a)
    · exact mem_biUnion (Finset.mem_insert_self _ _) (hk n h a)

private theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Y := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds top
  obtain ⟨V, hVK, hV, hVt⟩ := mem_nhds_iff.1 hKn
  obtain ⟨n, hn⟩ := (isOpen_iff.1 hV).2 hVt
  let U : OpenLongRay → Set Y := fun u ↦ {y | y = top ∨ ∃ m a, y = pt m a ∧ (m = n → a ≤ u)}
  have hUt : ∀ u, top ∈ U u := fun u ↦ .inl rfl
  have hUp : ∀ u m a, pt m a ∈ U u ↔ (m = n → a ≤ u) := by
    intro u m a
    constructor
    · rintro (h | ⟨m', a', h, h'⟩)
      · exact (pt_ne_top _ _ h).elim
      · obtain ⟨rfl, rfl⟩ := pt_inj h
        exact h'
    · exact fun h ↦ .inr ⟨m, a, rfl, h⟩
  have hUo : ∀ u, IsOpen (U u) := by
    intro u
    refine isOpen_iff.2 ⟨fun m a b hab hb ↦ ?_, fun _ ↦ ⟨n + 1, fun m hm a ↦ ?_⟩⟩
    · rw [hUp] at hb ⊢
      exact fun h ↦ hab.trans (hb h)
    · rw [hUp]
      intro h; omega
  obtain ⟨u, hu⟩ := hK.elim_directed_cover U hUo (fun y _ ↦ by
      refine cases_Y (P := fun y ↦ y ∈ ⋃ u, U u) (mem_iUnion.2 ⟨OpenLongRay.r 0, hUt _⟩)
        (fun m a ↦ mem_iUnion.2 ⟨a, (hUp _ _ _).2 fun _ ↦ le_rfl⟩) y)
    (directed_of_isDirected_le fun u v huv y ↦ by
      refine cases_Y (P := fun y ↦ y ∈ U u → y ∈ U v) (fun _ ↦ hUt v) (fun m a ha ↦ ?_) y
      rw [hUp] at ha ⊢
      exact fun h ↦ (ha h).trans huv)
  obtain ⟨v, hv⟩ := exists_gt u
  exact hv.not_ge ((hUp _ _ _).1 (hu (hVK (hn n le_rfl v))) rfl)

/-- **TBE-OP-11700.** There is a completely normal, separable, countably compact space that is
not weakly locally compact. -/
public theorem op11700 : FrontierMined.GeneralObstructionRowMUA11700 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance, not_weaklyLocallyCompact⟩

end TopologyByExample.OpenProblems.Resolved.LowerRaySequence
