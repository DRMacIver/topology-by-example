/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Separation
import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta

/-!
# Locally compact spaces with uncountably many levels

This is a variant of the construction of Gruenhage and Koszmider, Fund. Math. 149 (1996),
143–166, in which the compact levels are indexed by an arbitrary set with a rank function. Each tip
meets only finitely many levels of each rank. The resulting space is completely normal: the points
on all levels are treated by one open set, from which finitely many clopen sets per level are
removed in order to stay away from the tips of the opposing set.

The definitions and the proofs of the basic properties are adapted from
`TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Space` and
`TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Separation`, written by Codex.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.LadderCones

open GruenhageKoszmider (Layer)

/-- Ladders of cones on compact levels, with selections of representatives for all sets
of tips. -/
structure LSys (A I : Type) where
  /-- The labels of the clopen sets. -/
  Label : Type
  /-- The compact levels. -/
  L : I → Layer Label
  /-- The rank of a level. -/
  p : I → ℕ
  /-- The levels in the ladder of a tip. -/
  X : A → Set I
  /-- A tip meets finitely many levels of small rank. -/
  low : ∀ a k, {i | i ∈ X a ∧ p i < k}.Finite
  /-- Each ladder has levels of large rank. -/
  unbounded : ∀ a k, ∃ i ∈ X a, k ≤ p i
  /-- The label of a tip on a level. -/
  word : A → I → Label
  /-- The labels name nonempty cones. -/
  nonempty : ∀ a i, i ∈ X a → ((L i).cone (word a i)).Nonempty
  /-- Different tips have different labels. -/
  inj : ∀ i, InjOn (fun a ↦ word a i) {a | i ∈ X a}
  /-- Finite sets of representatives for a set of tips, which are empty along the ladders
  of the other tips. -/
  select : ∀ S : Set A, ∃ F : I → Set A, (∀ i, (F i).Finite) ∧
    (∀ i, F i ⊆ {b | b ∈ S ∧ i ∈ X b}) ∧
    ∀ a, ∃ k, ∀ i ∈ X a, k ≤ p i →
      (a ∈ S → (L i).cone (word a i) ⊆ ⋃ b ∈ F i, (L i).cone (word b i)) ∧ (a ∉ S → F i = ∅)
  /-- No choice of levels is finite-to-one. -/
  crowded : ∀ g : A → I, (∀ a, g a ∈ X a) → ∃ i, {a | g a = i}.Infinite

/-- The space consisting of the tips and the levels. -/
inductive Sp {A I : Type} (G : LSys A I) where
  /-- A tip. -/
  | tip : A → Sp G
  /-- A point on a level. -/
  | node : (i : I) → (G.L i).Pt → Sp G

namespace Sp

variable {A I : Type} {G : LSys A I}

/-- A basic neighbourhood of a tip. -/
def tail (G : LSys A I) (a : A) (k : ℕ) : Set (Sp G) :=
  {z | match z with
    | tip b => b = a
    | node i x => k ≤ G.p i ∧ i ∈ G.X a ∧ x ∈ (G.L i).cone (G.word a i)}

@[simp]
theorem tip_mem (a b : A) (k : ℕ) : tip b ∈ tail G a k ↔ b = a := Iff.rfl

theorem node_mem (a : A) (k : ℕ) (i : I) (x : (G.L i).Pt) :
    node i x ∈ tail G a k ↔ k ≤ G.p i ∧ i ∈ G.X a ∧ x ∈ (G.L i).cone (G.word a i) :=
  Iff.rfl

theorem tail_anti (a : A) {k l : ℕ} (h : k ≤ l) : tail G a l ⊆ tail G a k := by
  rintro (b | ⟨i, x⟩) hx
  · exact hx
  · exact ⟨h.trans hx.1, hx.2⟩

instance : TopologicalSpace (Sp G) where
  IsOpen U := (∀ i, IsOpen (node i ⁻¹' U)) ∧ ∀ a, tip a ∈ U → ∃ k, tail G a k ⊆ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), ?_⟩
    rintro a ⟨ha, ha'⟩
    obtain ⟨k, hk⟩ := hU.2 a ha
    obtain ⟨l, hl⟩ := hV.2 a ha'
    exact ⟨max k l, subset_inter ((tail_anti _ (le_max_left k l)).trans hk)
      ((tail_anti _ (le_max_right k l)).trans hl)⟩
  isOpen_sUnion U hU := by
    refine ⟨fun n ↦ ?_, fun a ha ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hV ↦ (hU V hV).1 n
    · obtain ⟨V, hV, haV⟩ := mem_sUnion.1 ha
      obtain ⟨k, hk⟩ := (hU V hV).2 a haV
      exact ⟨k, hk.trans (subset_sUnion_of_mem hV)⟩

theorem isOpen_iff {U : Set (Sp G)} : IsOpen U ↔
    (∀ i, IsOpen (node i ⁻¹' U)) ∧ ∀ a, tip a ∈ U → ∃ k, tail G a k ⊆ U :=
  Iff.rfl

theorem node_cont (i : I) : Continuous (node (G := G) i) :=
  continuous_def.2 fun _ h ↦ (isOpen_iff.1 h).1 i

theorem node_inj (i : I) : Function.Injective (node (G := G) i) := by
  intro x y h
  cases h
  rfl

theorem node_open (i : I) : IsOpenMap (node (G := G) i) := by
  intro U hU
  refine isOpen_iff.2 ⟨fun m ↦ ?_, ?_⟩
  · by_cases h : i = m
    · subst m
      rwa [preimage_image_eq _ (node_inj i)]
    · have he : node (G := G) m ⁻¹' (node i '' U) = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro x ⟨y, -, hy⟩
        exact h (node.inj hy).1
      rw [he]
      exact isOpen_empty
  · rintro a ⟨y, -, hy⟩
    cases hy

theorem tail_open (a : A) (k : ℕ) : IsOpen (tail G a k) := by
  refine isOpen_iff.2 ⟨fun i ↦ ?_, fun b hb ↦ ?_⟩
  · by_cases h : k ≤ G.p i ∧ i ∈ G.X a
    · have he : node i ⁻¹' tail G a k = (G.L i).cone (G.word a i) := by
        ext x
        simp [node_mem, h.1, h.2]
      rw [he]
      exact ((G.L i).clopen _).isOpen
    · have he : node i ⁻¹' tail G a k = ∅ :=
        eq_empty_of_forall_notMem fun _ hx ↦ h ⟨hx.1, hx.2.1⟩
      rw [he]
      exact isOpen_empty
  · rw [(tip_mem _ _ _).1 hb]
    exact ⟨k, Subset.rfl⟩

theorem level_open (i : I) : IsOpen (range (node (G := G) i)) :=
  (node_open i).isOpen_range

theorem level_compact (i : I) : IsCompact (range (node (G := G) i)) :=
  isCompact_range (node_cont i)

theorem disjoint_tails {a b : A} (h : a ≠ b) :
    ∃ k, Disjoint (tail G a k) (tail G b k) := by
  obtain ⟨F, -, -, hF⟩ := G.select {a}
  obtain ⟨i, hi⟩ := hF a
  obtain ⟨j, hj⟩ := hF b
  refine ⟨max i j, disjoint_left.2 ?_⟩
  rintro (c | ⟨n, x⟩) h₁ h₂
  · exact h (((tip_mem _ _ _).1 h₁).symm.trans ((tip_mem _ _ _).1 h₂))
  · have hn := (hi n h₁.2.1 ((le_max_left _ _).trans h₁.1)).1 rfl h₁.2.2
    rw [(hj n h₂.2.1 ((le_max_right _ _).trans h₂.1)).2 h.symm] at hn
    simp at hn

theorem sep_tip_node (a : A) (i : I) (x : (G.L i).Pt) :
    SeparatedNhds ({tip a} : Set (Sp G)) {node i x} := by
  refine ⟨_, _, tail_open a (G.p i + 1), level_open i, singleton_subset_iff.2 rfl,
    singleton_subset_iff.2 (mem_range_self _), disjoint_left.2 ?_⟩
  rintro _ hy ⟨y, rfl⟩
  exact Nat.not_succ_le_self _ hy.1

instance : T2Space (Sp G) := by
  refine (t2Space_iff _).2 ?_
  rintro (a | ⟨n, x⟩) (b | ⟨m, y⟩) h
  · obtain ⟨k, hk⟩ := disjoint_tails (G := G) (a := a) (b := b) (fun e ↦ h (e ▸ rfl))
    exact ⟨_, _, tail_open a k, tail_open b k, rfl, rfl, hk⟩
  · simpa [SeparatedNhds] using sep_tip_node (G := G) a m y
  · simpa [SeparatedNhds] using (sep_tip_node (G := G) b n x).symm
  · by_cases he : n = m
    · subst m
      obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation (fun e : x = y ↦ h (e ▸ rfl))
      exact ⟨_, _, node_open n U hU, node_open n V hV, mem_image_of_mem _ hx,
        mem_image_of_mem _ hy, disjoint_image_of_injective (node_inj _) hd⟩
    · refine ⟨_, _, level_open n, level_open m, mem_range_self _, mem_range_self _,
        disjoint_left.2 ?_⟩
      rintro _ ⟨z, rfl⟩ ⟨w, hw⟩
      exact he (node.inj hw.symm).1

/-- An open set containing a tip covers all but finitely many cones of its ladder. -/
theorem tail_compact (a : A) (k : ℕ) : IsCompact (tail G a k) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hu (show tip a ∈ tail G a k from rfl))
  obtain ⟨l, hl⟩ := (isOpen_iff.1 (ho i)).2 _ hi
  let S := {n | k ≤ G.p n ∧ n ∈ G.X a ∧ G.p n < l}
  let C := fun n ↦ node (G := G) n '' (G.L n).cone (G.word a n)
  have hf : S.Finite := (G.low a l).subset fun _ hn ↦ hn.2
  have hC : IsCompact (⋃ n ∈ S, C n) :=
    hf.isCompact_biUnion fun n _ ↦
      ((G.L n).clopen _).isClosed.isCompact.image (node_cont n)
  have hc : (⋃ n ∈ S, C n) ⊆ tail G a k := by
    intro z hz
    obtain ⟨n, hn, x, hx, rfl⟩ := mem_iUnion₂.1 hz
    exact ⟨hn.1, hn.2.1, hx⟩
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover U ho (hc.trans hu)
  refine ⟨insert i t, ?_⟩
  rintro (b | ⟨n, x⟩) hx
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hl hx⟩
  · rcases lt_or_ge (G.p n) l with hn | hn
    · obtain ⟨j, hj, hz⟩ := mem_iUnion₂.1 (ht (mem_iUnion₂.2
        ⟨n, ⟨hx.1, hx.2.1, hn⟩, x, hx.2.2, rfl⟩))
      exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hz⟩
    · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hl ⟨hn, hx.2⟩⟩

instance : WeaklyLocallyCompactSpace (Sp G) where
  exists_compact_mem_nhds
    | tip a => ⟨_, tail_compact a 0, (tail_open a 0).mem_nhds rfl⟩
    | node n x => ⟨_, level_compact n, (level_open n).mem_nhds (mem_range_self x)⟩

theorem tips_closed : IsClosed (range (tip (G := G))) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.2 ⟨fun n ↦ ?_, fun a ha ↦ (ha (mem_range_self a)).elim⟩
  have he : node n ⁻¹' (range (tip (G := G)))ᶜ = univ := by
    refine eq_univ_iff_forall.2 ?_
    rintro x ⟨a, h⟩
    cases h
  rw [he]
  exact isOpen_univ

/-- A locally finite expansion of the tips would give a finite-to-one choice of levels. -/
theorem not_paracompact : ¬ ParacompactSpace (Sp G) := by
  intro hp
  obtain ⟨V, ho, hc, hf, hs⟩ := precise_refinement_set (tips_closed (G := G))
    (fun a ↦ tail G a 0) (fun a ↦ tail_open _ _) (by
      rintro _ ⟨a, rfl⟩
      exact mem_iUnion.2 ⟨a, rfl⟩)
  have h : ∀ a, ∃ i ∈ G.X a, (V a ∩ range (node i)).Nonempty := by
    intro a
    obtain ⟨b, hb⟩ := mem_iUnion.1 (hc (mem_range_self a))
    have he := (tip_mem _ _ _).1 (hs b hb)
    subst b
    obtain ⟨k, hk⟩ := (isOpen_iff.1 (ho a)).2 a hb
    obtain ⟨n, hnX, hn⟩ := G.unbounded a k
    obtain ⟨x, hx⟩ := G.nonempty a n hnX
    exact ⟨n, hnX, node n x, hk ⟨hn, hnX, hx⟩, mem_range_self _⟩
  choose g hg hg' using h
  obtain ⟨i, hi⟩ := G.crowded g hg
  refine hi ((hf.finite_nonempty_inter_compact (level_compact i)).subset ?_)
  rintro a rfl
  exact hg' a

/-! ### Complete normality -/

variable {H J : Set (Sp G)}

/-- Clopen sets on the levels which contain the late cones of the tips whose tails above `m`
miss `J`, stay away from `J`, and vanish late on the ladders of all other tips. -/
theorem exists_shield (J : Set (Sp G)) (m : ℕ) : ∃ C : (i : I) → Set (G.L i).Pt,
    (∀ i, IsClopen (C i)) ∧ (∀ i x, x ∈ C i → node i x ∉ J) ∧
    ∀ a, ∃ k, ∀ i ∈ G.X a, k ≤ G.p i →
      (Disjoint (tail G a m) J → (G.L i).cone (G.word a i) ⊆ C i) ∧
      (¬ Disjoint (tail G a m) J → C i = ∅) := by
  obtain ⟨F, hf, hs, hc⟩ := G.select {a | Disjoint (tail G a m) J}
  have hfin : ∀ i, {b | b ∈ F i ∧ m ≤ G.p i}.Finite := fun i ↦ (hf i).subset fun _ h ↦ h.1
  refine ⟨fun i ↦ ⋃ b ∈ {b | b ∈ F i ∧ m ≤ G.p i}, (G.L i).cone (G.word b i),
    fun i ↦ (hfin i).isClopen_biUnion fun _ _ ↦ (G.L i).clopen _, fun i x hx hj ↦ ?_,
    fun a ↦ ?_⟩
  · obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 hx
    obtain ⟨hbS, hib⟩ := hs i hb.1
    exact disjoint_left.1 hbS (show node i x ∈ tail G b m from ⟨hb.2, hib, hxb⟩) hj
  · obtain ⟨k, hk⟩ := hc a
    refine ⟨max k m, fun i hi hki ↦ ⟨fun ha x hx ↦ ?_, fun ha ↦ ?_⟩⟩
    · obtain ⟨b, hb, he⟩ := mem_iUnion₂.1 ((hk i hi ((le_max_left _ _).trans hki)).1 ha hx)
      exact mem_iUnion₂.2 ⟨b, ⟨hb, (le_max_right _ _).trans hki⟩, he⟩
    · have := (hk i hi ((le_max_left _ _).trans hki)).2 ha
      simp [this]

/-- Tips with a common cutoff have an open expansion whose closure misses `J`. -/
theorem expand_tips (J : Set (Sp G)) (m : ℕ) : ∃ V : Set (Sp G), IsOpen V ∧
    (∀ a, Disjoint (tail G a m) J → tip a ∈ V) ∧ Disjoint (closure V) J := by
  obtain ⟨C, hC, hCJ, hc⟩ := exists_shield J m
  let V : Set (Sp G) := {z | match z with
    | tip a => Disjoint (tail G a m) J
    | node i x => x ∈ C i}
  refine ⟨V, isOpen_iff.2 ⟨fun i ↦ (hC i).isOpen, fun a ha ↦ ?_⟩, fun _ h ↦ h,
    disjoint_left.2 ?_⟩
  · obtain ⟨k, hk⟩ := hc a
    refine ⟨k, ?_⟩
    rintro (b | ⟨i, x⟩) hx
    · rw [(tip_mem _ _ _).1 hx]
      exact ha
    · exact (hk i hx.2.1 hx.1).1 ha hx.2.2
  · rintro (a | ⟨i, x⟩) hx hj
    · have ha : ¬ Disjoint (tail G a m) J := fun h ↦ disjoint_left.1 h rfl hj
      obtain ⟨k, hk⟩ := hc a
      obtain ⟨z, hz, hzV⟩ := mem_closure_iff.1 hx _ (tail_open a k) rfl
      rcases z with b | ⟨i, x⟩
      · have he := (tip_mem _ _ _).1 hz
        subst b
        exact ha hzV
      · have hzV' : x ∈ C i := hzV
        rw [(hk i hz.2.1 hz.1).2 ha] at hzV'
        exact hzV'
    · have hx' : x ∈ closure (C i) := by
        change x ∈ closure (node i ⁻¹' V)
        rw [← (node_open i).preimage_closure_eq_closure_preimage (node_cont i)]
        exact hx
      exact hCJ i x ((hC i).isClosed.closure_subset hx') hj

/-- A tip outside the closure of a set has a tail missing it. -/
theorem exists_tail {a : A} (h : tip a ∉ closure J) : ∃ m, Disjoint (tail G a m) J := by
  obtain ⟨m, hm⟩ := (isOpen_iff.1 isClosed_closure.isOpen_compl).2 a h
  exact ⟨m, disjoint_left.2 fun _ hx hy ↦ hm hx (subset_closure hy)⟩

/-- The points of `H` on all levels are covered by one open set whose closure misses `J`. -/
theorem level_cover (hd : Disjoint H (closure J)) (hd' : Disjoint (closure H) J) :
    ∃ V : Set (Sp G), IsOpen V ∧ Disjoint (closure V) J ∧
      ∀ i x, node i x ∈ H → node i x ∈ V := by
  have hsep : ∀ i, SeparatedNhds (node i ⁻¹' H) (node i ⁻¹' J) := by
    intro i
    refine separatedNhds_iff_disjoint.2 (completely_normal ?_ ?_)
    · rw [← (node_open i).preimage_closure_eq_closure_preimage (node_cont i)]
      exact hd'.preimage _
    · rw [← (node_open i).preimage_closure_eq_closure_preimage (node_cont i)]
      exact hd.preimage _
  choose U W hU hW hHU hJW hUW using hsep
  choose C hC hCH hc using exists_shield H
  let T : (i : I) → Set (G.L i).Pt := fun i ↦ U i \ ⋃ m ∈ Iic (G.p i), C m i
  have hT : ∀ i, IsOpen (T i) := fun i ↦ (hU i).sdiff
    ((finite_Iic (G.p i)).isClosed_biUnion fun m _ ↦ (hC m i).isClosed)
  let V : Set (Sp G) := {z | match z with
    | tip _ => False
    | node i x => x ∈ T i}
  refine ⟨V, isOpen_iff.2 ⟨hT, fun a ha ↦ ha.elim⟩, disjoint_left.2 ?_, fun i x hx ↦
    ⟨hHU i hx, fun h ↦ ?_⟩⟩
  · rintro (a | ⟨i, x⟩) hx hj
    · obtain ⟨m, hm⟩ := exists_tail (disjoint_right.1 hd' hj)
      obtain ⟨k, hk⟩ := hc m a
      obtain ⟨z, hz, hzV⟩ := mem_closure_iff.1 hx _ (tail_open a (max k m)) rfl
      rcases z with b | ⟨i, x⟩
      · exact hzV
      · have hzT : x ∈ T i := hzV
        exact hzT.2 (mem_iUnion₂.2 ⟨m, (le_max_right _ _).trans hz.1,
          (hk i hz.2.1 ((le_max_left _ _).trans hz.1)).1 hm hz.2.2⟩)
    · obtain ⟨_, ⟨y, hy, rfl⟩, hyV⟩ := mem_closure_iff.1 hx _ (node_open i _ (hW i))
        (mem_image_of_mem _ (hJW i hj))
      have hyT : y ∈ T i := hyV
      exact disjoint_left.1 (hUW i) hyT.1 hy
  · obtain ⟨m, -, hm⟩ := mem_iUnion₂.1 h
    exact hCH m i x hm hx

private theorem open_cover (hd : Disjoint H (closure J)) (hd' : Disjoint (closure H) J) :
    ∃ U : ℕ → Set (Sp G), (∀ n, IsOpen (U n)) ∧
      (∀ n, Disjoint (closure (U n)) J) ∧ H ⊆ ⋃ n, U n := by
  choose V hV ht hdV using expand_tips J
  obtain ⟨W, hW, hdW, hn⟩ := level_cover hd hd'
  refine ⟨fun n ↦ V n ∪ W, fun n ↦ (hV n).union hW, fun n ↦ ?_, ?_⟩
  · rw [closure_union]
    exact disjoint_union_left.2 ⟨hdV n, hdW⟩
  · rintro (a | ⟨i, x⟩) hx
    · obtain ⟨m, hm⟩ := exists_tail (disjoint_left.1 hd hx)
      exact mem_iUnion.2 ⟨m, Or.inl (ht m a hm)⟩
    · exact mem_iUnion.2 ⟨0, Or.inr (hn i x hx)⟩

instance : CompletelyNormalSpace (Sp G) where
  completely_normal H J hd' hd := by
    obtain ⟨U, hu, hdu, hH⟩ := open_cover hd hd'
    obtain ⟨V, hv, hdv, hJ⟩ := open_cover hd'.symm hd.symm
    exact separatedNhds_iff_disjoint.1
      (MrowkaQSetConstruction.separated_of_countable_open_covers hu hv hH hJ hdu hdv)

end Sp

end TopologyByExample.LadderCones
