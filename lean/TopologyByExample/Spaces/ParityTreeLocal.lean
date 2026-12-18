/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParityTreeBasis
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Local properties of the parity tree

The focal cones converge along each parity to the corresponding lower
point. Successive punctured cones share a link.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ParityTree

open ParityTree.Space

private theorem compact_ray (x : Space) (N : ℕ) (S : ℕ → Set Space)
    (hc : ∀ j, IsCompact (S j))
    (ht : ∀ V, IsOpen V → x ∈ V → ∀ᶠ j in atTop, S j ⊆ V) :
    IsCompact (insert x (⋃ j ≥ N, S j)) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hs ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs (mem_insert _ _))
  obtain ⟨M, hm⟩ := eventually_atTop.mp (ht _ (ho i) hi)
  have hk : IsCompact (⋃ j ∈ Finset.Ico N M, S j) :=
    (Finset.Ico N M).isCompact_biUnion fun j _ ↦ hc j
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U ho (by
    intro y hy
    obtain ⟨j,hj,he⟩ := mem_iUnion₂.mp hy
    exact hs (Or.inr (mem_iUnion₂.mpr ⟨j,(Finset.mem_Ico.mp hj).1,he⟩)))
  refine ⟨insert i t, ?_⟩
  rintro y (rfl | hy)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨j,hj,he⟩ := mem_iUnion₂.mp hy
  by_cases h : M ≤ j
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hm j h he⟩
  obtain ⟨k,hk,h⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr
    ⟨j,Finset.mem_Ico.mpr ⟨hj,lt_of_not_ge h⟩,he⟩))
  exact mem_iUnion₂.mpr ⟨k, Finset.mem_insert_of_mem hk, h⟩

theorem compact_Bq (w : List ℕ) : IsCompact (Bq w) := by
  refine isCompact_of_finite_subcover fun U ho hs ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs (mem_insert _ _))
  exact ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp, Bq_subset (ho i) hi hy⟩⟩

private def side (w : List ℕ) (b : Bool) (N : ℕ) :=
  insert (r w b) (⋃ j ≥ N, if parity j = b then Bq (j :: w) else ∅)

private theorem compact_side (w : List ℕ) (b : Bool) (N : ℕ) : IsCompact (side w b N) := by
  refine compact_ray _ _ _ (fun j ↦ ?_) (fun V ho h ↦ ?_)
  · split
    · exact compact_Bq _
    exact isCompact_empty
  refine (ho.extra w b h).mono fun j hj ↦ ?_
  split
  · exact Bq_subset ho (hj ‹_›)
  exact empty_subset _

theorem Bq_child (w : List ℕ) (j : ℕ) : Bq (j :: w) ⊆ Z w :=
  Bq_subset (open_Z w) (Y_subset_Z _ (child_subset w j (by simp)))

private theorem Z_split (w : List ℕ) :
    Z w = insert (p w) (incomingEdges w ∪ prevEdges w ∪ (side w false 0 ∪ side w true 0)) := by
  have part (b : Bool) : side w b 0 ⊆ Z w := by
    refine insert_subset (Y_subset_Z _ (r_mem_Y _ _)) (iUnion₂_subset fun j _ ↦ ?_)
    split
    · exact Bq_child _ _
    exact empty_subset _
  refine Subset.antisymm ?_ (insert_subset (Y_subset_Z _ (p_mem_Y _))
    (union_subset (union_subset (fun _ h ↦ Or.inl (Or.inr h)) (fun _ h ↦ Or.inr h))
      (union_subset (part false) (part true))))
  rintro x ((h | h) | h)
  · rcases decompose h with rfl | ⟨(_ | _),rfl⟩ | ⟨j,rfl⟩ | ⟨j,hj⟩
    · exact mem_insert _ _
    · exact Or.inr (Or.inr (Or.inl (mem_insert _ _)))
    · exact Or.inr (Or.inr (Or.inr (mem_insert _ _)))
    · have hm : e w j ∈ side w (parity j) 0 := by
        refine Or.inr (mem_iUnion₂.mpr ⟨j, Nat.zero_le _, ?_⟩)
        rw [ite_eq_left rfl]
        exact Z_subset_Bq _ (Or.inl (Or.inr rfl))
      exact Or.inr (Or.inr (by cases h : parity j <;> rw [h] at hm <;> tauto))
    have hm : x ∈ side w (parity j) 0 := by
      refine Or.inr (mem_iUnion₂.mpr ⟨j, Nat.zero_le _, ?_⟩)
      rw [ite_eq_left rfl]
      exact (open_Bq _).focal _ (mem_insert _ _) hj
    exact Or.inr (Or.inr (by cases h : parity j <;> rw [h] at hm <;> tauto))
  · exact Or.inr (Or.inl (Or.inl h))
  exact Or.inr (Or.inl (Or.inr h))

theorem compact_Z (w : List ℕ) : IsCompact (Z w) := by
  rw [Z_split]
  exact (((incomingEdges_finite w).union (prevEdges_finite w)).isCompact.union
    ((compact_side w false 0).union (compact_side w true 0))).insert _

theorem compact_Bp (w : List ℕ) (N : ℕ) : IsCompact (Bp w N) := by
  have hc := compact_ray (p w) N (fun j ↦ Z (j :: w)) (fun _ ↦ compact_Z _) fun V ho h ↦
    (ho.tail w h).mono fun _ hj ↦ Z_subset ho hj
  rw [Bp, union_comm, ← insert_union]
  exact hc.union (incomingEdges_finite w).isCompact

theorem compact_Br (w : List ℕ) (b : Bool) (N : ℕ) : IsCompact (Br w b N) := by
  rw [Br, union_comm, ← insert_union]
  exact (compact_side w b N).union (compact_Bp w N)

instance : LocallyCompactSpace Space := by
  refine ⟨fun x U hu ↦ ?_⟩
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | p w =>
    obtain ⟨N, hn⟩ := Bp_subset ho hx
    exact ⟨_, (open_Bp w N).mem_nhds (mem_insert _ _), hn.trans hs, compact_Bp w N⟩
  | r w b =>
    obtain ⟨N, hn⟩ := Br_subset ho hx
    exact ⟨_, (open_Br w b N).mem_nhds (mem_insert _ _), hn.trans hs, compact_Br w b N⟩
  | q w =>
    exact ⟨_, (open_Bq w).mem_nhds (mem_insert _ _), (Bq_subset ho hx).trans hs, compact_Bq w⟩
  | e w j =>
    exact ⟨_, (open_edge w j).mem_nhds rfl, singleton_subset_iff.mpr (hs hx), isCompact_singleton⟩


private theorem centered {S : Set Space} {x : Space} (hx : x ∈ S)
    (h : ∀ V, IsOpen V → x ∈ V → S ⊆ V) : IsPreconnected S := by
  rintro U V hu hv hc ⟨y,hy,he⟩ ⟨z,hz,hf⟩
  rcases hc hx with h₁ | h₂
  · exact ⟨z,hz,h _ hu h₁ hz,hf⟩
  exact ⟨y,hy,he,h _ hv h₂ hy⟩

theorem preconnected_Bq (w : List ℕ) : IsPreconnected (Bq w) :=
  centered (mem_insert _ _) fun _ ho h ↦ Bq_subset ho h

private def ray (w : List ℕ) (N : ℕ) (S : List ℕ → Set Space) :=
  insert (p w) (incomingEdges w ∪ ⋃ j ≥ N, S (j :: w))

private theorem preconnected_ray (w : List ℕ) (N : ℕ) (S : List ℕ → Set Space)
    (hs : ∀ v, Z v ⊆ S v) (hc : ∀ v, IsPreconnected (S v)) :
    IsPreconnected (ray w N S) := by
  let T := ⋃ j ≥ N, S (j :: w)
  have ht : IsPreconnected T := by
    refine IsPreconnected.biUnion_of_chain (t := Ici N) ordConnected_Ici
      (fun j _ ↦ hc (j :: w)) ?_
    intro j _ _
    rw [Order.succ_eq_add_one]
    exact ⟨e w j, hs _ (Or.inl (Or.inr rfl)), hs _ (Or.inr rfl)⟩
  have hp : p w ∈ closure T := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨j,hj,hn⟩ := ((ho.tail w hu).and (eventually_ge_atTop N)).exists
    exact ⟨_, hj (p_mem_Y _), mem_iUnion₂.mpr ⟨j, hn, hs _ (Y_subset_Z _ (p_mem_Y _))⟩⟩
  have h₁ : IsPreconnected (insert (p w) T) :=
    ht.subset_closure (subset_insert _ _) (insert_subset hp subset_closure)
  have h₂ : IsPreconnected (insert (p w) (incomingEdges w)) :=
    centered (mem_insert _ _) fun _ ho h ↦ insert_subset h (incomingEdges_subset ho h)
  simpa only [ray, T, insert_union, union_insert, insert_eq_of_mem (mem_insert _ _)] using
    h₂.union (p w) (mem_insert _ _) (mem_insert _ _) h₁

theorem preconnected_Z (w : List ℕ) : IsPreconnected (Z w) := by
  have hp : p w ∈ ray w 0 Bq := mem_insert _ _
  have hr (b : Bool) : r w b ∈ closure (ray w 0 Bq) :=
    mem_closure_iff.mpr fun _ ho hx ↦ ⟨_, ho.lower w b hx, hp⟩
  have hin {x : Space} (j : ℕ) (h : x ∈ Bq (j :: w)) : x ∈ ray w 0 Bq :=
    Or.inr (Or.inr (mem_iUnion₂.mpr ⟨j,Nat.zero_le _,h⟩))
  refine (preconnected_ray w 0 Bq Z_subset_Bq preconnected_Bq).subset_closure ?_ ?_
  · exact insert_subset (Y_subset_Z _ (p_mem_Y _)) (union_subset (fun _ h ↦ Or.inl (Or.inr h))
      (iUnion₂_subset fun j _ ↦ Bq_child _ j))
  rintro x ((h | h) | h)
  · rcases decompose h with rfl | ⟨b,rfl⟩ | ⟨j,rfl⟩ | ⟨j,hj⟩
    · exact subset_closure hp
    · exact hr b
    · exact subset_closure (hin j (Z_subset_Bq _ (Or.inl (Or.inr rfl))))
    exact subset_closure (hin j ((open_Bq _).focal _ (mem_insert _ _) hj))
  · exact subset_closure (Or.inr (Or.inl h) : x ∈ ray w 0 Bq)
  exact subset_closure (hin 0 (Or.inr (Or.inr h)))

theorem preconnected_Bp (w : List ℕ) (N : ℕ) : IsPreconnected (Bp w N) :=
  preconnected_ray w N Z (fun _ ↦ Subset.rfl) preconnected_Z

theorem preconnected_Br (w : List ℕ) (b : Bool) (N : ℕ) : IsPreconnected (Br w b N) := by
  have hs : Bp w N ⊆ Br w b N := fun _ h ↦ Or.inr (Or.inl h)
  have hp : p w ∈ Bp w N := mem_insert _ _
  apply isPreconnected_of_forall (p w)
  rintro x (rfl | h | h)
  · exact ⟨_, insert_subset (mem_insert _ _) hs, Or.inr hp, mem_insert _ _,
      (preconnected_Bp w N).subset_closure (subset_insert _ _)
        (insert_subset (mem_closure_iff.mpr fun _ ho h ↦ ⟨_, ho.lower w b h, hp⟩) subset_closure)⟩
  · exact ⟨_, hs, hp, h, preconnected_Bp w N⟩
  obtain ⟨j,hj,h⟩ := mem_iUnion₂.mp h
  by_cases he : parity j = b
  · rw [ite_eq_left he] at h
    have ht : Bq (j :: w) ⊆ Br w b N := fun y hy ↦
      Or.inr (Or.inr (mem_iUnion₂.mpr ⟨j,hj,by rwa [ite_eq_left he]⟩))
    have hm := Y_subset_Z _ (p_mem_Y (j :: w))
    exact ⟨_, union_subset hs ht, Or.inl hp, Or.inr h,
      (preconnected_Bp w N).union' ⟨_, Or.inr (Or.inr (mem_iUnion₂.mpr ⟨j,hj,hm⟩)),
        Z_subset_Bq _ hm⟩ (preconnected_Bq _)⟩
  simp [he] at h


instance : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hu ↦ ?_
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | p w =>
    obtain ⟨N, hn⟩ := Bp_subset ho hx
    exact ⟨_, (open_Bp w N).mem_nhds (mem_insert _ _), preconnected_Bp w N, hn.trans hs⟩
  | r w b =>
    obtain ⟨N, hn⟩ := Br_subset ho hx
    exact ⟨_, (open_Br w b N).mem_nhds (mem_insert _ _), preconnected_Br w b N, hn.trans hs⟩
  | q w =>
    exact ⟨_, (open_Bq w).mem_nhds (mem_insert _ _), preconnected_Bq w, (Bq_subset ho hx).trans hs⟩
  | e w j =>
    exact ⟨_, (open_edge w j).mem_nhds rfl, isPreconnected_singleton,
      singleton_subset_iff.mpr (hs hx)⟩

private theorem addr_Bq {w : List ℕ} {x : Space} (h : x ∈ Bq w)
    (hn : ∀ v j, x ≠ e v j) : w <:+ addr x := by
  rcases h with rfl | ((h | h) | h) | h
  · simp
  · exact h.1
  · cases w with
    | nil => cases h
    | cons j v => exact (hn v j h).elim
  · rcases w with _ | ⟨_ | j,v⟩
    · cases h
    · cases h
    exact (hn v j h).elim
  rcases w with _ | ⟨_ | k, _ | ⟨_ | j,v⟩⟩
  all_goals first | exact (hn _ _ h).elim | cases h

private theorem r_nmem_Bp (w : List ℕ) (b : Bool) : r w b ∉ Bp w 0 := by
  rintro (he | h | h)
  · cases he
  · cases w <;> simp [incomingEdges] at h
  obtain ⟨j,_,hj⟩ := mem_iUnion₂.mp h
  have := (addr_Bq (Z_subset_Bq _ hj) (by simp)).length_le
  simp at this

private theorem r_eq {w : List ℕ} {b c : Bool} (h : r w c ∈ Br w b 0) : b = c := by
  rcases h with he | h | h
  · exact (r.inj he).2.symm
  · exact (r_nmem_Bp _ _ h).elim
  obtain ⟨j,_,hj⟩ := mem_iUnion₂.mp h
  split at hj
  · have := (addr_Bq hj (by simp)).length_le
    simp at this
  cases hj

private theorem q_nmem_Z (w : List ℕ) : q w ∉ Z w := by
  rintro ((h | h) | h)
  · exact h.2 rfl
  · cases w <;> simp [incomingEdges] at h
  rcases w with _ | ⟨_ | j,v⟩ <;> simp [prevEdges] at h

private theorem same_addr {x y : Space} (h : Inseparable x y) : addr x <:+ addr y := by
  by_cases he : ∃ w j, y = e w j
  · obtain ⟨w,j,rfl⟩ := he
    have hx : x = e w j := (h.mem_open_iff (open_edge w j)).mpr rfl
    simp [hx]
  push Not at he
  apply addr_Bq ((h.mem_open_iff (open_Bq (addr x))).mp ?_) he
  exact (open_Bq _).focal _ (mem_insert _ _) (by simp)

instance : T0Space Space where
  t0 x y h := by
    have he := (same_addr h).eq_of_length_le (same_addr h.symm).length_le
    have hq {w} {z} (hi : Inseparable (q w) z) (hz : z ∈ Y w) : False :=
      q_nmem_Z w ((hi.mem_open_iff (open_Z w)).mpr (Y_subset_Z _ hz))
    have hp {w b} (hi : Inseparable (p w) (r w b)) : False :=
      r_nmem_Bp w b ((hi.mem_open_iff (open_Bp w 0)).mp (mem_insert _ _))
    cases x with
    | e w j => exact ((h.mem_open_iff (open_edge w j)).mp rfl : y = e w j).symm
    | _ =>
      cases y with
      | e w j => exact (h.mem_open_iff (open_edge w j)).mpr rfl
      | _ =>
        simp only [addr] at he
        subst_vars
        first
        | rfl
        | exact (hp h).elim
        | exact (hp h.symm).elim
        | exact (hq h (by simp)).elim
        | exact (hq h.symm (by simp)).elim
        | exact congrArg (r _) (r_eq ((h.mem_open_iff (open_Br _ _ 0)).mp (mem_insert _ _)))

end TopologyByExample.ParityTree
