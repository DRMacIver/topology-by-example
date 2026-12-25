/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PolyhedronCocycle
import Mathlib.Tactic

/-!
# Barycentric subdivision of finite complexes

The barycentric subdivision of a finite simplicial complex has the nonempty simplices as vertices
and the chains of simplices as simplices. It inherits connectedness and the triviality of edge
cocycles. For the second subdivision there is a map of the vertices to the vertices of the original
complex such that the neighbours of every simplex go to a simplex.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

open TopologyByExample.OpenProblems.QagtPartQ1 Polyhedron

variable {A : Type} [AddCommGroup A] {m : ℕ} (K : Set (Finset (Fin m)))

/-- The number of nonempty simplices. -/
noncomputable def sdCard : ℕ := Nat.card {s : Finset (Fin m) // s ∈ K ∧ s.Nonempty}

/-- The simplex which is a given vertex of the subdivision. -/
noncomputable def sdVert (i : Fin (sdCard K)) : Finset (Fin m) :=
  ((Finite.equivFin {s : Finset (Fin m) // s ∈ K ∧ s.Nonempty}).symm i).val

/-- The barycentric subdivision. -/
def sd : Set (Finset (Fin (sdCard K))) :=
  {S | ∀ i ∈ S, ∀ j ∈ S, sdVert K i ⊆ sdVert K j ∨ sdVert K j ⊆ sdVert K i}

theorem sdVert_mem (i : Fin (sdCard K)) : sdVert K i ∈ K :=
  ((Finite.equivFin {s : Finset (Fin m) // s ∈ K ∧ s.Nonempty}).symm i).property.1

theorem sdVert_nonempty (i : Fin (sdCard K)) : (sdVert K i).Nonempty :=
  ((Finite.equivFin {s : Finset (Fin m) // s ∈ K ∧ s.Nonempty}).symm i).property.2

theorem sdVert_injective : Function.Injective (sdVert K) := fun _ _ h ↦
  (Finite.equivFin _).symm.injective (Subtype.ext h)

variable {K}

theorem exists_sdVert {s : Finset (Fin m)} (hs : s ∈ K) (hn : s.Nonempty) :
    ∃ i, sdVert K i = s :=
  ⟨Finite.equivFin _ ⟨s, hs, hn⟩, congrArg Subtype.val (Equiv.symm_apply_apply _ _)⟩

theorem pair_mem_sd {i j : Fin (sdCard K)} (h : sdVert K i ⊆ sdVert K j) : {i, j} ∈ sd K := by
  intro a ha b hb
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp [h]

theorem triple_mem_sd {i j l : Fin (sdCard K)} (h : sdVert K i ⊆ sdVert K j)
    (h' : sdVert K j ⊆ sdVert K l) : {i, j, l} ∈ sd K := by
  intro a ha b hb
  simp only [Finset.mem_insert, Finset.mem_singleton] at ha hb
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    simp [h, h', h.trans h']

theorem isSimplicialComplex_sd (hK : IsSimplicialComplex m K) :
    IsSimplicialComplex (sdCard K) (sd K) := by
  refine ⟨?_, fun i a ha b hb ↦ ?_, fun s hs t hts a ha b hb ↦ hs a (hts ha) b (hts hb)⟩
  · obtain ⟨i, -⟩ := exists_sdVert (hK.2.1 ⟨0, hK.1⟩) (Finset.singleton_nonempty _)
    exact i.pos
  · rw [Finset.mem_singleton] at ha hb
    rw [ha, hb]
    exact Or.inl Subset.rfl

/-- A chain of simplices has a least element. -/
theorem exists_least {S : Finset (Fin (sdCard K))} (hS : S ∈ sd K) (hn : S.Nonempty) :
    ∃ i ∈ S, ∀ j ∈ S, sdVert K i ⊆ sdVert K j := by
  obtain ⟨i, hi, h⟩ := S.exists_min_image (fun i ↦ (sdVert K i).card) hn
  refine ⟨i, hi, fun j hj ↦ (hS i hi j hj).elim id fun h' ↦ ?_⟩
  exact (Finset.eq_of_subset_of_card_le h' (h j hj)).ge

/-- A chain of simplices has a largest element. -/
theorem exists_greatest {S : Finset (Fin (sdCard K))} (hS : S ∈ sd K) (hn : S.Nonempty) :
    ∃ i ∈ S, ∀ j ∈ S, sdVert K j ⊆ sdVert K i := by
  obtain ⟨i, hi, h⟩ := S.exists_max_image (fun i ↦ (sdVert K i).card) hn
  refine ⟨i, hi, fun j hj ↦ (hS i hi j hj).elim (fun h' ↦ ?_) id⟩
  exact (Finset.eq_of_subset_of_card_le h' (h j hj)).ge

/-- The simplices of the subdivision have at most as many vertices as those of the complex. -/
theorem card_le_of_mem_sd {n : ℕ} (hn : ∀ s ∈ K, s.card ≤ n) :
    ∀ S ∈ sd K, S.card ≤ n := by
  intro S hS
  have hinj : Set.InjOn (fun i ↦ (sdVert K i).card) (S : Set (Fin (sdCard K))) := by
    intro i hi j hj hij
    refine sdVert_injective K ?_
    rcases hS i hi j hj with h | h
    · exact Finset.eq_of_subset_of_card_le h hij.ge
    · exact (Finset.eq_of_subset_of_card_le h hij.le).symm
  rw [← Finset.card_image_of_injOn hinj, ← Nat.add_sub_cancel (n := n) (m := 1),
    ← Nat.card_Icc]
  refine Finset.card_le_card fun l hl ↦ ?_
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hl
  exact Finset.mem_Icc.2 ⟨(sdVert_nonempty K i).card_pos, hn _ (sdVert_mem K i)⟩

/-- The subdivision inherits the triviality of the edge cocycles. -/
theorem edgeAcyclic_sd (hK : IsSimplicialComplex m K) (hA : EdgeAcyclic A K) :
    EdgeAcyclic A (sd K) := by
  intro g hg
  choose e he using fun v ↦ exists_sdVert (hK.2.1 v) (Finset.singleton_nonempty v)
  have hself : ∀ i, g i i = 0 := fun i ↦ by
    simpa using hg i i i (by simpa using (isSimplicialComplex_sd hK).2.1 i)
  have hsymm : ∀ i j, sdVert K i ⊆ sdVert K j → g j i = - g i j := fun i j h ↦ by
    have := hg i j i (by rw [show ({i, j, i} : Finset _) = {i, j} by ext; simp; tauto]
                         exact pair_mem_sd h)
    rw [hself] at this
    exact (neg_eq_of_add_eq_zero_right this).symm
  have hev : ∀ v i, v ∈ sdVert K i → sdVert K (e v) ⊆ sdVert K i := fun v i h ↦ by
    rw [he]
    exact Finset.singleton_subset_iff.2 h
  have hmem : ∀ u v w : Fin m, {u, v, w} ∈ K →
      ∃ i, u ∈ sdVert K i ∧ v ∈ sdVert K i ∧ w ∈ sdVert K i := fun u v w h ↦ by
    obtain ⟨i, hi⟩ := exists_sdVert h ⟨u, by simp⟩
    exact ⟨i, by simp [hi]⟩
  have hindep : ∀ u v i j, u ∈ sdVert K i → v ∈ sdVert K i → u ∈ sdVert K j → v ∈ sdVert K j →
      g (e u) i - g (e v) i = g (e u) j - g (e v) j := by
    intro u v i j hui hvi huj hvj
    obtain ⟨l, hl⟩ := exists_sdVert (hK.2.2 _ (sdVert_mem K i) {u, v}
      (Finset.insert_subset hui (Finset.singleton_subset_iff.2 hvi))) ⟨u, by simp⟩
    have hul : u ∈ sdVert K l := by simp [hl]
    have hvl : v ∈ sdVert K l := by simp [hl]
    have h : ∀ i, u ∈ sdVert K i → v ∈ sdVert K i →
        g (e u) i - g (e v) i = g (e u) l - g (e v) l := fun i hu hv ↦ by
      have hli : sdVert K l ⊆ sdVert K i := by
        rw [hl]
        exact Finset.insert_subset hu (Finset.singleton_subset_iff.2 hv)
      rw [← hg _ _ _ (triple_mem_sd (hev u l hul) hli),
        ← hg _ _ _ (triple_mem_sd (hev v l hvl) hli)]
      abel
    rw [h i hui hvi, h j huj hvj]
  classical
  let g₀ : Fin m → Fin m → A := fun u v ↦
    if h : ∃ i, u ∈ sdVert K i ∧ v ∈ sdVert K i then
      g (e u) h.choose - g (e v) h.choose else 0
  have hg₀ : ∀ u v i, u ∈ sdVert K i → v ∈ sdVert K i → g₀ u v = g (e u) i - g (e v) i := by
    intro u v i hu hv
    have h : ∃ i, u ∈ sdVert K i ∧ v ∈ sdVert K i := ⟨i, hu, hv⟩
    simp only [g₀, h, dite_true]
    exact hindep u v _ i h.choose_spec.1 h.choose_spec.2 hu hv
  obtain ⟨β, hβ⟩ := hA g₀ fun u v w h ↦ by
    obtain ⟨i, hu, hv, hw⟩ := hmem u v w h
    rw [hg₀ u v i hu hv, hg₀ v w i hv hw, hg₀ u w i hu hw]
    abel
  choose u hu using sdVert_nonempty K
  have key : ∀ i j, sdVert K i ⊆ sdVert K j →
      g i j = (β (u j) + g (e (u j)) j) - (β (u i) + g (e (u i)) i) := by
    intro i j h
    have h1 := hg _ _ _ (triple_mem_sd (hev _ _ (hu i)) h)
    have h2 := hβ (u i) (u j) (hK.2.2 _ (sdVert_mem K j) _
      (Finset.insert_subset (h (hu i)) (Finset.singleton_subset_iff.2 (hu j))))
    rw [hg₀ _ _ j (h (hu i)) (hu j), ← h1] at h2
    have h3 : g i j = (g (e (u i)) i + g i j - g (e (u j)) j) - g (e (u i)) i +
        g (e (u j)) j := by abel
    rw [h3, h2]
    abel
  refine ⟨fun i ↦ β (u i) + g (e (u i)) i, fun i j hij ↦ ?_⟩
  rcases hij i (by simp) j (by simp) with h | h
  · exact key i j h
  · rw [hsymm j i h, key j i h, neg_sub]

/-- Vertices are joined by edge paths. -/
def EdgeConnected (K : Set (Finset (Fin m))) : Prop :=
  ∀ u v, Relation.ReflTransGen (fun u v ↦ {u, v} ∈ K) u v

theorem EdgeConnected.joined (hK : IsSimplicialComplex m K) (h : EdgeConnected K) (u v : Fin m) :
    Joined (vert hK u) (vert hK v) := by
  induction h u v with
  | refl => exact Joined.refl _
  | tail _ h ih => exact ih.trans ⟨(exists_segment hK h).choose⟩

theorem edgeConnected_sd (hK : IsSimplicialComplex m K) (h : EdgeConnected K) :
    EdgeConnected (sd K) := by
  choose e he using fun v ↦ exists_sdVert (hK.2.1 v) (Finset.singleton_nonempty v)
  have h1 : ∀ v i, v ∈ sdVert K i → {e v, i} ∈ sd K := fun v i h ↦ pair_mem_sd (by
    rw [he]
    exact Finset.singleton_subset_iff.2 h)
  have h2 : ∀ u v, Relation.ReflTransGen (fun u v ↦ {u, v} ∈ sd K) (e u) (e v) := fun u v ↦ by
    induction h u v with
    | refl => exact .refl
    | @tail v w _ h ih =>
      obtain ⟨i, hi⟩ := exists_sdVert h ⟨v, by simp⟩
      refine (ih.tail (h1 v i (by simp [hi]))).tail ?_
      rw [Finset.pair_comm]
      exact h1 w i (by simp [hi])
  intro i j
  obtain ⟨u, hu⟩ := sdVert_nonempty K i
  obtain ⟨v, hv⟩ := sdVert_nonempty K j
  refine Relation.ReflTransGen.head ?_ ((h2 u v).tail (h1 v j hv))
  rw [Finset.pair_comm]
  exact h1 u i hu

/-- A vertex common to all simplices of a chain. -/
theorem exists_common (c : Fin (sdCard (sd K))) :
    ∃ u, ∀ i ∈ sdVert (sd K) c, u ∈ sdVert K i := by
  obtain ⟨i, -, h⟩ := exists_least (sdVert_mem _ c) (sdVert_nonempty _ c)
  obtain ⟨u, hu⟩ := sdVert_nonempty K i
  exact ⟨u, fun j hj ↦ h j hj hu⟩

/-- The map from the vertices of the second subdivision to the vertices of the complex. -/
noncomputable def sdMap (c : Fin (sdCard (sd K))) : Fin m := (exists_common c).choose

theorem sdMap_mem (c : Fin (sdCard (sd K))) : ∀ i ∈ sdVert (sd K) c, sdMap c ∈ sdVert K i :=
  (exists_common c).choose_spec

open Classical in
/-- The neighbours of a nonempty simplex of the second subdivision go to a simplex. -/
theorem image_star_mem (hK : IsSimplicialComplex m K) {σ : Finset (Fin (sdCard (sd K)))}
    (hσ : σ.Nonempty) :
    (Finset.univ.filter fun i ↦ insert i σ ∈ sd (sd K)).image sdMap ∈ K := by
  obtain ⟨c, hc⟩ := hσ
  obtain ⟨j, hj, hjS⟩ := exists_greatest (sdVert_mem _ c) (sdVert_nonempty _ c)
  refine hK.2.2 _ (sdVert_mem K j) _ fun v hv ↦ ?_
  obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hv
  rcases (Finset.mem_filter.1 hi).2 i (by simp) c (by simp [hc]) with h | h
  · obtain ⟨l, hl⟩ := sdVert_nonempty _ i
    exact hjS l (h hl) (sdMap_mem i l hl)
  · exact sdMap_mem i j (h hj)

end TopologyByExample.OpenProblems.Resolved.Cocycle
