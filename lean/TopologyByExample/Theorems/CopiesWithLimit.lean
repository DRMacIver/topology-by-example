/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Copies of a compact space with a limit point

Let `j` map a space `Z` into a compact space `S`. Take countably many disjoint copies of `S`
and one more point, whose neighbourhoods contain for each `z` a fixed neighbourhood of `j z` in
all but finitely many copies. If each `j z` has a neighbourhood missing any given countable set
that does not contain it, then the compact sets have only finitely many traces of points of `Z`
outside finitely many copies. So the covers of the compact sets of the resulting space
correspond to the ω-covers of `Z`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {S Z : Type*}

/-- Countably many copies of `S` and a limit point. -/
inductive CopiesWithLimit (j : Z → S)
  /-- The additional point. -/
  | limit
  /-- The point `s` in the copy with number `n`. -/
  | pt (s : S) (n : ℕ)

namespace CopiesWithLimit

open CoverGames

variable {j : Z → S}

instance : Inhabited (CopiesWithLimit j) := ⟨limit⟩

theorem pt_injective (n : ℕ) : Function.Injective fun s ↦ (pt s n : CopiesWithLimit j) :=
  fun _ _ h ↦ (pt.inj h).1

variable [TopologicalSpace S]

/-- A set is open if its trace on each copy is open and, in case it contains the limit, it
contains for each `z` a fixed neighbourhood of `j z` in all but finitely many copies. -/
instance : TopologicalSpace (CopiesWithLimit j) where
  IsOpen U := (∀ n, IsOpen {s | pt s n ∈ U}) ∧
    (limit ∈ U → ∀ z, ∃ N ∈ 𝓝 (j z), ∃ m, ∀ n ≥ m, ∀ s ∈ N, pt s n ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨univ, univ_mem, 0, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun h z ↦ ?_⟩
    obtain ⟨N, hN, m, hm⟩ := hU.2 h.1 z
    obtain ⟨M, hM, k, hk⟩ := hV.2 h.2 z
    exact ⟨N ∩ M, inter_mem hN hM, max m k, fun n hn s hs ↦
      ⟨hm n ((le_max_left _ _).trans hn) s hs.1, hk n ((le_max_right _ _).trans hn) s hs.2⟩⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨fun n ↦ ?_, fun ⟨U, hU, hl⟩ z ↦ ?_⟩
    · have : {s | (pt s n : CopiesWithLimit j) ∈ ⋃₀ 𝒰} = ⋃ U ∈ 𝒰, {s | pt s n ∈ U} := by
        ext s
        simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1 n
    · obtain ⟨N, hN, m, hm⟩ := (h U hU).2 hl z
      exact ⟨N, hN, m, fun n hn s hs ↦ ⟨U, hU, hm n hn s hs⟩⟩

theorem isOpen_iff {U : Set (CopiesWithLimit j)} : IsOpen U ↔
    (∀ n, IsOpen {s | pt s n ∈ U}) ∧
      (limit ∈ U → ∀ z, ∃ N ∈ 𝓝 (j z), ∃ m, ∀ n ≥ m, ∀ s ∈ N, pt s n ∈ U) := Iff.rfl

theorem isClosed_iff {C : Set (CopiesWithLimit j)} : IsClosed C ↔
    (∀ n, IsClosed {s | pt s n ∈ C}) ∧
      (limit ∉ C → ∀ z, ∃ N ∈ 𝓝 (j z), ∃ m, ∀ n ≥ m, ∀ s ∈ N, pt s n ∉ C) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact and_congr_left' (forall_congr' fun n ↦ isOpen_compl_iff (s := {s | pt s n ∈ C}))

theorem isOpen_image {n : ℕ} {U : Set S} (hU : IsOpen U) :
    IsOpen ((fun s ↦ (pt s n : CopiesWithLimit j)) '' U) := by
  refine ⟨fun k ↦ ?_, fun ⟨_, _, h⟩ ↦ nomatch h⟩
  by_cases h : n = k
  · subst h
    simpa using hU
  · simp [h]

theorem continuous_pt (n : ℕ) : Continuous fun s ↦ (pt s n : CopiesWithLimit j) :=
  continuous_def.mpr fun _ hU ↦ hU.1 n

theorem isOpenEmbedding_pt (n : ℕ) :
    IsOpenEmbedding fun s ↦ (pt s n : CopiesWithLimit j) :=
  .of_continuous_injective_isOpenMap (continuous_pt n) (pt_injective n) fun _ ↦ isOpen_image

theorem isClosedEmbedding_pt (n : ℕ) :
    IsClosedEmbedding fun s ↦ (pt s n : CopiesWithLimit j) := by
  refine ⟨(isOpenEmbedding_pt n).isEmbedding, isClosed_iff.mpr ⟨fun k ↦ ?_, fun _ z ↦
    ⟨univ, univ_mem, n + 1, ?_⟩⟩⟩
  · by_cases h : n = k
    · simp [h]
    · simp [h]
  · rintro k hk s - ⟨_, h⟩
    have := (pt.inj h).2
    omega

/-- The union of the first `m` copies. -/
def first (j : Z → S) (m : ℕ) : Set (CopiesWithLimit j) :=
  ⋃ n ∈ Iio m, range fun s ↦ pt s n

omit [TopologicalSpace S] in
theorem pt_mem_first {m n : ℕ} {s : S} : (pt s n : CopiesWithLimit j) ∈ first j m ↔ n < m := by
  simp [first]

/-- The limit, the first `m` copies and the copies of finitely many points. -/
def tail (j : Z → S) (m : ℕ) (F : Set Z) : Set (CopiesWithLimit j) :=
  insert limit (first j m ∪ {x | ∃ z ∈ F, ∃ n, x = pt (j z) n})

theorem tendsto_limit (z : Z) :
    Tendsto (fun n ↦ (pt (j z) n : CopiesWithLimit j)) atTop (𝓝 limit) := by
  refine tendsto_atTop_nhds.mpr fun U hl hU ↦ ?_
  obtain ⟨N, hN, m, hm⟩ := hU.2 hl z
  exact ⟨m, fun n hn ↦ hm n hn _ (mem_of_mem_nhds hN)⟩

theorem isCompact_first [CompactSpace S] (m : ℕ) : IsCompact (first j m) :=
  (finite_Iio m).isCompact_biUnion fun n _ ↦ isCompact_range (continuous_pt n)

theorem isCompact_tail [CompactSpace S] (m : ℕ) {F : Set Z} (hF : F.Finite) :
    IsCompact (tail j m F) := by
  have h : tail j m F = {limit} ∪ (first j m ∪
      ⋃ z ∈ F, insert limit (range fun n ↦ (pt (j z) n : CopiesWithLimit j))) := by
    ext x
    cases x <;> simp [tail, first, eq_comm]
  rw [h]
  exact isCompact_singleton.union ((isCompact_first m).union
    (hF.isCompact_biUnion fun z _ ↦ (tendsto_limit z).isCompact_insert_range))

instance [CompactSpace S] : SigmaCompactSpace (CopiesWithLimit j) := by
  refine ⟨fun m ↦ insert limit (first j m), fun m ↦ (isCompact_first m).insert _,
    eq_univ_of_forall fun x ↦ ?_⟩
  cases x with
  | limit => exact mem_iUnion.mpr ⟨0, mem_insert _ _⟩
  | pt s n => exact mem_iUnion.mpr ⟨n + 1, Or.inr (pt_mem_first.mpr n.lt_succ_self)⟩

/-- Every `j z` has a neighbourhood missing any given countable set not containing it. -/
def Avoids (j : Z → S) : Prop :=
  ∀ z, ∀ D : Set S, D.Countable → j z ∉ D → ∃ N ∈ 𝓝 (j z), Disjoint N D

/-- Outside finitely many copies a compact set contains only copies of finitely many points of
`Z`. -/
theorem exists_subset_tail [T1Space S] (hj : Avoids j) {K : Set (CopiesWithLimit j)}
    (hK : IsCompact K) : ∃ m, ∃ F : Set Z, F.Finite ∧ K ⊆ tail j m F := by
  classical
  by_contra! hn
  have key (l : List (S × ℕ)) : ∃ p : S × ℕ, pt p.1 p.2 ∈ K ∧
      ∀ q ∈ l, q.2 < p.2 ∧ (q.1 = p.1 → p.1 ∉ range j) := by
    obtain ⟨m, hm⟩ : ∃ m, ∀ q ∈ l, q.2 < m := by
      obtain ⟨m, hm⟩ := (l.map Prod.snd).toFinset.bddAbove
      exact ⟨m + 1, fun q hq ↦ Nat.lt_succ_of_le (hm (by simpa using ⟨q.1, hq⟩))⟩
    let A : Set S := {s | s ∈ range j ∧ ∃ q ∈ l, q.1 = s}
    have hA : A.Finite := ((l.map Prod.fst).toFinset.finite_toSet).subset fun s hs ↦ by
      obtain ⟨-, q, hq, rfl⟩ := hs
      simpa using ⟨q.2, hq⟩
    obtain ⟨F, hF, hFA⟩ : ∃ F : Set Z, F.Finite ∧ j '' F = A := by
      have := hA.to_subtype
      choose f hf using fun s : A ↦ s.property.1
      refine ⟨range f, finite_range f, Subset.antisymm ?_ fun s hs ↦ ⟨_, ⟨⟨s, hs⟩, rfl⟩, hf _⟩⟩
      rintro _ ⟨_, ⟨s, rfl⟩, rfl⟩
      exact (hf s).symm ▸ s.property
    obtain ⟨x, hx, hxt⟩ := not_subset.mp (hn m F hF)
    cases x with
    | limit => exact (hxt (mem_insert _ _)).elim
    | pt s n =>
      refine ⟨(s, n), hx, fun q hq ↦ ⟨(hm q hq).trans_le (not_lt.mp fun h ↦
        hxt (Or.inr (Or.inl (pt_mem_first.mpr h)))), fun he hr ↦ hxt (Or.inr (Or.inr ?_))⟩⟩
      obtain ⟨z, hz, h⟩ := hFA.symm.subset (show s ∈ A from ⟨hr, q, hq, he⟩)
      exact ⟨z, hz, n, by rw [h]⟩
  choose g hgK hg using key
  let L (n : ℕ) : List (S × ℕ) := Nat.rec [] (fun _ l ↦ g l :: l) n
  let p (n : ℕ) := g (L n)
  have hmem {i n : ℕ} (h : i < n) : p i ∈ L n := by
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | rfl
      · exact List.mem_cons_of_mem _ (ih h)
      · exact List.mem_cons_self
  have hmono : StrictMono fun n ↦ (p n).2 := fun i n h ↦ (hg (L n) _ (hmem h)).1
  let C (k : ℕ) : Set (CopiesWithLimit j) := {x | ∃ i ≥ k, x = pt (p i).1 (p i).2}
  have hC (k : ℕ) : IsClosed (C k) := by
    refine isClosed_iff.mpr ⟨fun n ↦ Subsingleton.isClosed ?_, fun _ z ↦ ?_⟩
    · rintro s ⟨i, _, hs⟩ t ⟨l, _, ht⟩
      obtain ⟨rfl, hi⟩ := pt.inj hs
      obtain ⟨rfl, hl⟩ := pt.inj ht
      rw [hmono.injective (hi.symm.trans hl)]
    obtain ⟨N, hN, hd⟩ := hj z (range (fun i ↦ (p i).1) \ {j z})
      ((countable_range _).mono sdiff_subset) fun h ↦ h.2 rfl
    have hu : ∃ m, ∀ i, (p i).1 = j z → (p i).2 < m := by
      by_cases h : ∃ i, (p i).1 = j z
      · obtain ⟨i, hi⟩ := h
        refine ⟨(p i).2 + 1, fun l hl ↦ ?_⟩
        rcases lt_trichotomy i l with h | rfl | h
        · exact ((hg (L l) _ (hmem h)).2 (hi.trans hl.symm) ⟨z, hl.symm⟩).elim
        · exact Nat.lt_succ_self _
        · exact (hmono h).trans (Nat.lt_succ_self _)
      · exact ⟨0, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
    obtain ⟨m, hm⟩ := hu
    refine ⟨N, hN, m, fun n hn s hs ⟨i, _, he⟩ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := pt.inj he
    by_cases h : (p i).1 = j z
    · exact (hm i h).not_ge hn
    · exact disjoint_left.mp hd hs ⟨⟨i, rfl⟩, h⟩
  obtain ⟨k, hk⟩ := hK.elim_directed_cover (fun k ↦ (C k)ᶜ) (fun k ↦ (hC k).isOpen_compl) (by
      intro x _
      rw [mem_iUnion]
      by_contra! h
      have h' (k : ℕ) : x ∈ C k := not_notMem.mp (h k)
      obtain ⟨i, _, hi⟩ := h' 0
      obtain ⟨l, hl, hx⟩ := h' (i + 1)
      have := hmono.injective (pt.inj (hi.symm.trans hx)).2
      omega)
    (directed_of_isDirected_le fun a b hab ↦ compl_subset_compl.mpr
      fun x ⟨i, hi, hx⟩ ↦ ⟨i, hab.trans hi, hx⟩)
  exact hk (hgK (L k)) ⟨k, le_rfl, rfl⟩

/-! ### Cover games -/

/-- The points of `Z` whose copies all lie in a set. -/
def trace (j : Z → S) (U : Set (CopiesWithLimit j)) : Set Z := {z | ∀ n, pt (j z) n ∈ U}

omit [TopologicalSpace S] in
theorem tail_subset {U : Set (CopiesWithLimit j)} {m : ℕ} {F : Set Z}
    (hU : insert limit (first j m) ⊆ U) (hF : F ⊆ trace j U) : tail j m F ⊆ U := by
  rintro x (rfl | hx | ⟨z, hz, n, rfl⟩)
  · exact hU (mem_insert _ _)
  · exact hU (Or.inr hx)
  · exact hF hz n

variable [TopologicalSpace Z]

theorem isOpen_trace (hc : Continuous j) {U : Set (CopiesWithLimit j)} (hU : IsOpen U)
    (hl : limit ∈ U) : IsOpen (trace j U) := by
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨N, hN, m, hm⟩ := hU.2 hl z
  have h : (⋂ n ∈ Iio m, {s | pt s n ∈ U}) ∈ 𝓝 (j z) :=
    (biInter_mem (finite_Iio m)).mpr fun n _ ↦ (hU.1 n).mem_nhds (hz n)
  filter_upwards [hc.continuousAt (inter_mem hN h)] with y hy n
  by_cases hn : m ≤ n
  · exact hm n hn _ hy.1
  · exact mem_iInter₂.mp hy.2 n (not_le.mp hn)

private theorem allows_image {α β : Type*} (f : α → β) {r : Size} {s : Set α}
    (hs : r.allows s) : r.allows (f '' s) := by
  cases r with
  | one =>
    obtain ⟨x, rfl⟩ := hs
    exact ⟨f x, image_singleton⟩
  | fin => exact Set.Finite.image _ hs

private theorem allows_singleton {α : Type*} (r : Size) (a : α) : r.allows {a} := by
  cases r with
  | one => exact ⟨a, rfl⟩
  | fin => exact finite_singleton a

/-- One row of covers: the choices capture any finite set of points of `Z`, together with the
prescribed initial copies. -/
private theorem select_row [CompactSpace S] (hc : Continuous j) {r : Size}
    (h : Wins .omega r .sequence Z) (b : ℕ → ℕ) (U : ℕ → Set (Set (CopiesWithLimit j)))
    (hU : ∀ n, Legal .compact (U n)) :
    ∃ G : ℕ → Set (Set (CopiesWithLimit j)), (∀ n, G n ⊆ U n ∧ r.allows (G n)) ∧
      ∀ F : Set Z, F.Finite → ∃ n, ∃ u ∈ G n, tail j (b n) F ⊆ u := by
  classical
  have hex (n : ℕ) (F : Set Z) (hF : F.Finite) : ∃ u ∈ U n, tail j (b n) F ⊆ u :=
    (hU n).2.2.2 _ (isCompact_tail _ hF)
  by_cases hu : ∃ n, ∃ u ∈ U n, insert limit (first j (b n)) ⊆ u ∧ trace j u = univ
  · obtain ⟨n, u, hun, hb, ht⟩ := hu
    choose v hv using fun k ↦ (hU k).1
    refine ⟨fun k ↦ {if k = n then u else v k}, fun k ↦ ⟨singleton_subset_iff.mpr ?_,
      allows_singleton r _⟩, fun F _ ↦ ⟨n, u, by simp, tail_subset hb (by simp [ht])⟩⟩
    by_cases hk : k = n
    · subst hk
      simpa using hun
    · simpa [hk] using hv k
  push Not at hu
  let V (n : ℕ) : Set (Set Z) :=
    trace j '' {u ∈ U n | insert limit (first j (b n)) ⊆ u}
  have hbase {n : ℕ} {F : Set Z} {u : Set (CopiesWithLimit j)} (h : tail j (b n) F ⊆ u) :
      insert limit (first j (b n)) ⊆ u :=
    (insert_subset_insert subset_union_left).trans h
  have hV (n : ℕ) : Legal .omega (V n) := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · obtain ⟨u, hun, hs⟩ := hex n ∅ finite_empty
      exact ⟨_, u, ⟨hun, hbase hs⟩, rfl⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact isOpen_trace hc ((hU n).2.1 u hu.1) (hu.2 (mem_insert _ _))
    · rintro - ⟨u, hu', he⟩
      exact hu n u hu'.1 hu'.2 he
    · intro F hF
      obtain ⟨u, hun, hs⟩ := hex n F hF
      exact ⟨_, ⟨u, ⟨hun, hbase hs⟩, rfl⟩, fun z hz n ↦
        hs (Or.inr (Or.inr ⟨z, hz, n, rfl⟩))⟩
  obtain ⟨A, _, hw⟩ := h.out
  obtain ⟨hA, hcov⟩ := hw V hV
  choose! f hf using fun (n : ℕ) (v : Set Z) (hv : v ∈ V n) ↦ hv
  refine ⟨fun n ↦ f n '' A V n, fun n ↦ ⟨?_, allows_image _ (hA n).2⟩, fun F hF ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hf n v ((hA n).1 hv)).1.1
  · obtain ⟨v, hv, hFv⟩ := hcov F hF
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    obtain ⟨hv', he⟩ := hf n v ((hA n).1 hn)
    exact ⟨n, _, mem_image_of_mem _ hn, tail_subset hv'.2 (by rwa [he])⟩

/-- Selections for ω-covers of `Z` give selections for the covers of the compact sets. -/
theorem wins_compact [CompactSpace S] [T1Space S] (hc : Continuous j) (hj : Avoids j) {r : Size}
    (h : Wins .omega r .sequence Z) : Wins .compact r .sequence (CopiesWithLimit j) := by
  classical
  have key (U : ℕ → Set (Set (CopiesWithLimit j))) : ∃ G : ℕ → Set (Set (CopiesWithLimit j)),
      (∀ n, Legal .compact (U n)) → (∀ n, G n ⊆ U n ∧ r.allows (G n)) ∧
        Covers .compact (⋃ n, G n) := by
    by_cases hU : ∀ n, Legal .compact (U n)
    swap
    · exact ⟨fun _ ↦ ∅, fun h ↦ (hU h).elim⟩
    choose G hG hcov using fun i ↦ select_row hc h (fun n ↦ Nat.pair i n)
      (fun n ↦ U (Nat.pair i n)) fun n ↦ hU _
    refine ⟨fun n ↦ G n.unpair.1 n.unpair.2, fun _ ↦ ⟨fun n ↦ ?_, fun K hK ↦ ?_⟩⟩
    · simpa only [Nat.pair_unpair] using hG n.unpair.1 n.unpair.2
    obtain ⟨m, F, hF, hs⟩ := exists_subset_tail hj hK
    obtain ⟨n, u, hu, ht⟩ := hcov m F hF
    refine ⟨u, mem_iUnion.mpr ⟨Nat.pair m n, by simpa only [Nat.unpair_pair] using hu⟩,
      hs.trans (Subset.trans ?_ ht)⟩
    refine insert_subset_insert (union_subset_union_left _ ?_)
    exact biUnion_subset_biUnion_left (Iio_subset_Iio (Nat.left_le_pair m n))
  choose G hG using key
  exact ⟨G, fun U V _ he ↦ by rw [show U = V from funext fun i ↦ he i trivial], hG⟩

/-- A winning strategy for the covers of the compact sets gives a winning strategy in the
Menger game on `Z`. -/
theorem strategicMenger_of_compact [T1Space S] (hj : IsInducing j) (ha : Avoids j) {e : S}
    (he : e ∉ range j) (h : Wins .compact .fin .history (CopiesWithLimit j)) :
    Wins .point .fin .history Z := by
  classical
  obtain ⟨A, hread, hw⟩ := h.out
  have hlift (V : Set Z) : ∃ W : Set S, IsOpen V → IsOpen W ∧ e ∉ W ∧ j ⁻¹' W = V := by
    by_cases hV : IsOpen V
    · obtain ⟨W, hW, hWV⟩ := hj.isOpen_iff.mp hV
      refine ⟨W \ {e}, fun _ ↦ ⟨hW.sdiff isClosed_singleton, fun h ↦ h.2 rfl, ?_⟩⟩
      rw [← hWV]
      ext z
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun hz ↦ he ⟨z, hz⟩⟩⟩
    · exact ⟨∅, fun h ↦ (hV h).elim⟩
  choose W hWo using hlift
  let big (G : Set (Set Z)) (m : ℕ) : Set (CopiesWithLimit j) :=
    {x | ∀ s, x = pt s m → s ∈ ⋃ V ∈ G, W V}
  let cov (O : Set (Set Z)) : Set (Set (CopiesWithLimit j)) :=
    {u | ∃ G ⊆ O, G.Finite ∧ ∃ m, u = big G m}
  have hbig (O : Set (Set Z)) (hO : Legal .point O) {G : Set (Set Z)} (hG : G ⊆ O) (m : ℕ) :
      IsOpen (big G m) := by
    refine ⟨fun n ↦ ?_, fun _ z ↦ ⟨univ, univ_mem, m + 1, fun n hn s _ t ht ↦ ?_⟩⟩
    · by_cases hn : n = m
      · subst hn
        convert isOpen_biUnion fun V (hV : V ∈ G) ↦ (hWo V (hO.2.1 V (hG hV))).1 using 1
        ext s
        exact ⟨fun h ↦ h s rfl, fun h t ht ↦ (pt.inj ht).1 ▸ h⟩
      · convert isOpen_univ (X := S) using 1
        exact eq_univ_of_forall fun s t ht ↦ (hn (pt.inj ht).2).elim
    · have := (pt.inj ht).2
      omega
  have hlegal (O : Set (Set Z)) (hO : Legal .point O) : Legal .compact (cov O) := by
    refine ⟨⟨_, ∅, empty_subset _, finite_empty, 0, rfl⟩, ?_, ?_, fun K hK ↦ ?_⟩
    · rintro _ ⟨G, hG, -, m, rfl⟩
      exact hbig O hO hG m
    · rintro - ⟨G, hG, -, m, hu⟩
      have : pt e m ∈ big G m := hu ▸ mem_univ _
      obtain ⟨V, hV, h⟩ := mem_iUnion₂.mp (this e rfl)
      exact (hWo V (hO.2.1 V (hG hV))).2.1 h
    obtain ⟨m, F, hF, hs⟩ := exists_subset_tail ha hK
    choose f hf hzf using fun z : Z ↦ hO.2.2.2 {z} ⟨z, rfl⟩
    refine ⟨_, ⟨f '' F, image_subset_iff.mpr fun z _ ↦ hf z, hF.image f, m, rfl⟩, ?_⟩
    intro x hx s hxs
    subst hxs
    rcases hs hx with h | h | ⟨z, hz, n, h⟩
    · cases h
    · exact (lt_irrefl _ (pt_mem_first.mp h)).elim
    · obtain ⟨rfl, -⟩ := pt.inj h
      refine mem_biUnion (mem_image_of_mem f hz) ?_
      change z ∈ j ⁻¹' W (f z)
      rw [(hWo _ (hO.2.1 _ (hf z))).2.2]
      exact hzf z rfl
  choose! g hg hgf m hm using fun (O : Set (Set Z)) (u : Set (CopiesWithLimit j))
    (hu : u ∈ cov O) ↦ hu
  refine ⟨fun O n ↦ ⋃ u ∈ A (fun i ↦ cov (O i)) n, g (O n) u, fun O P n hOP ↦ ?_,
    fun O hO ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · dsimp only
    rw [hread _ _ n fun i hi ↦ congrArg cov (hOP i hi), hOP n (show n ≤ n from le_rfl)]
  · obtain ⟨hs, hf⟩ := (hw _ fun i ↦ hlegal _ (hO i)).1 n
    exact ⟨iUnion₂_subset fun u hu ↦ hg _ _ (hs hu),
      Set.Finite.biUnion hf fun u hu ↦ hgf _ _ (hs hu)⟩
  rintro _ ⟨z, rfl⟩
  obtain ⟨hs, hcov⟩ := hw _ fun i ↦ hlegal _ (hO i)
  obtain ⟨u, hu, hz⟩ := hcov _ (tendsto_limit (j := j) z).isCompact_insert_range
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have hu' := (hs n).1 hn
  have hzu : pt (j z) (m (O n) u) ∈ big (g (O n) u) (m (O n) u) := by
    rw [← hm _ _ hu']
    exact hz (Or.inr ⟨_, rfl⟩)
  obtain ⟨V, hV, h⟩ := mem_iUnion₂.mp (hzu _ rfl)
  refine ⟨V, mem_iUnion.mpr ⟨n, mem_biUnion hn hV⟩, singleton_subset_iff.mpr ?_⟩
  rw [← (hWo V ((hO n).2.1 V (hg _ _ hu' hV))).2.2]
  exact h

/-- A selection of one member of each cover of the compact sets gives a selection of one member
of each ω-cover of `Z`. -/
theorem omegaRothberger_of_compact [T1Space S] (hj : IsInducing j) (ha : Avoids j) {e : S}
    (he : e ∉ range j) (h : Wins .compact .one .sequence (CopiesWithLimit j)) :
    Wins .omega .one .sequence Z := by
  classical
  obtain ⟨A, -, hw⟩ := h.out
  have hlift (V : Set Z) : ∃ W : Set S, IsOpen V → IsOpen W ∧ e ∉ W ∧ j ⁻¹' W = V := by
    by_cases hV : IsOpen V
    · obtain ⟨W, hW, hWV⟩ := hj.isOpen_iff.mp hV
      refine ⟨W \ {e}, fun _ ↦ ⟨hW.sdiff isClosed_singleton, fun h ↦ h.2 rfl, ?_⟩⟩
      rw [← hWV]
      ext z
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun hz ↦ he ⟨z, hz⟩⟩⟩
    · exact ⟨∅, fun h ↦ (hV h).elim⟩
  choose W hWo using hlift
  let big (V : Set Z) (m : ℕ) : Set (CopiesWithLimit j) := {x | ∀ s, x = pt s m → s ∈ W V}
  let cov (O : Set (Set Z)) : Set (Set (CopiesWithLimit j)) := {u | ∃ V ∈ O, ∃ m, u = big V m}
  have hlegal (O : Set (Set Z)) (hO : Legal .omega O) : Legal .compact (cov O) := by
    obtain ⟨V₀, hV₀⟩ := hO.1
    refine ⟨⟨_, V₀, hV₀, 0, rfl⟩, ?_, ?_, fun K hK ↦ ?_⟩
    · rintro _ ⟨V, hV, m, rfl⟩
      refine ⟨fun n ↦ ?_, fun _ z ↦ ⟨univ, univ_mem, m + 1, fun n hn s _ t ht ↦ ?_⟩⟩
      · by_cases hn : n = m
        · subst hn
          convert (hWo V (hO.2.1 V hV)).1 using 1
          ext s
          exact ⟨fun h ↦ h s rfl, fun h t ht ↦ (pt.inj ht).1 ▸ h⟩
        · convert isOpen_univ (X := S) using 1
          exact eq_univ_of_forall fun s t ht ↦ (hn (pt.inj ht).2).elim
      · have := (pt.inj ht).2
        omega
    · rintro - ⟨V, hV, m, hu⟩
      have : pt e m ∈ big V m := hu ▸ mem_univ _
      exact (hWo V (hO.2.1 V hV)).2.1 (this e rfl)
    obtain ⟨m, F, hF, hs⟩ := exists_subset_tail ha hK
    obtain ⟨V, hV, hFV⟩ := hO.2.2.2 F hF
    refine ⟨_, ⟨V, hV, m, rfl⟩, fun x hx s hxs ↦ ?_⟩
    subst hxs
    rcases hs hx with h | h | ⟨z, hz, n, h⟩
    · cases h
    · exact (lt_irrefl _ (pt_mem_first.mp h)).elim
    · obtain ⟨rfl, -⟩ := pt.inj h
      change z ∈ j ⁻¹' W V
      rw [(hWo _ (hO.2.1 _ hV)).2.2]
      exact hFV hz
  have key (O : ℕ → Set (Set Z)) (hO : ∀ n, Legal .omega (O n)) : ∃ g : ℕ → Set Z,
      (∀ n, g n ∈ O n) ∧ ∀ F : Set Z, F.Finite → ∃ n, F ⊆ g n := by
    obtain ⟨hs, hcov⟩ := hw _ fun i ↦ hlegal _ (hO i)
    choose u hu using fun n ↦ (hs n).2
    choose V hV m hm using fun n ↦ (hs n).1 ((hu n).symm ▸ mem_singleton (u n))
    refine ⟨V, hV, fun F hF ↦ ?_⟩
    have hK : IsCompact (insert limit (⋃ z ∈ F, insert limit (range fun n ↦ pt (j z) n)) :
        Set (CopiesWithLimit j)) :=
      (hF.isCompact_biUnion fun z _ ↦ (tendsto_limit z).isCompact_insert_range).insert _
    obtain ⟨v, hv, hFv⟩ := hcov _ hK
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    rw [hu n, mem_singleton_iff] at hn
    subst hn
    refine ⟨n, fun z hz ↦ ?_⟩
    have h : pt (j z) (m n) ∈ big (V n) (m n) := by
      rw [← hm n]
      exact hFv (Or.inr (mem_biUnion hz (Or.inr ⟨_, rfl⟩)))
    rw [← (hWo _ ((hO n).2.1 _ (hV n))).2.2]
    exact h _ rfl
  choose! g hg hgF using key
  refine ⟨fun O n ↦ {g O n}, fun U V _ he ↦ ?_, fun O hO ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg O hO n), _, rfl⟩, fun F hF ↦ ?_⟩⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  · obtain ⟨n, hn⟩ := hgF O hO F hF
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

/-- The relation between the covers of the compact sets and the ω-covers of `Z`, for the three
selection principles and games considered here. -/
theorem compact_covers [CompactSpace S] [T1Space S] (hj : IsInducing j) (ha : Avoids j) :
    (Wins .omega .fin .sequence Z → Wins .compact .fin .sequence (CopiesWithLimit j)) ∧
      (Wins .omega .one .sequence Z → Wins .compact .one .sequence (CopiesWithLimit j)) ∧
        ((range j)ᶜ.Nonempty → Wins .compact .fin .history (CopiesWithLimit j) →
          Wins .point .fin .history Z) ∧
        ((range j)ᶜ.Nonempty → Wins .compact .one .sequence (CopiesWithLimit j) →
          Wins .omega .one .sequence Z) :=
  ⟨wins_compact hj.continuous ha, wins_compact hj.continuous ha,
    fun ⟨_, he⟩ ↦ strategicMenger_of_compact hj ha he,
    fun ⟨_, he⟩ ↦ omegaRothberger_of_compact hj ha he⟩

/-! ### Other properties -/

omit [TopologicalSpace Z] in
/-- If compact subsets of `S` are closed, the same holds with the limit added. -/
theorem kcSpace [h : KCSpace S] : KCSpace (CopiesWithLimit j) := by
  refine ⟨fun K hK ↦ isClosed_iff.mpr ⟨fun n ↦ ?_, fun hl z ↦ ?_⟩⟩
  · exact h.isClosed_of_isCompact _ ((isClosedEmbedding_pt n).isCompact_preimage hK)
  · by_contra! hn
    obtain ⟨m, hm⟩ := hK.elim_directed_cover (fun m ↦ first j m)
      (fun m ↦ isOpen_biUnion fun n _ ↦ (isOpenEmbedding_pt n).isOpen_range) (fun x hx ↦ by
        cases x with
        | limit => exact (hl hx).elim
        | pt s n => exact mem_iUnion.mpr ⟨n + 1, pt_mem_first.mpr n.lt_succ_self⟩)
      (directed_of_isDirected_le fun a b hab ↦
        biUnion_subset_biUnion_left (Iio_subset_Iio hab))
    obtain ⟨n, hn, s, -, hs⟩ := hn univ univ_mem m
    exact (pt_mem_first.mp (hm hs)).not_ge hn

omit [TopologicalSpace Z] in
/-- The space is not Hausdorff if `S` is not. -/
theorem not_t2Space (h : ¬T2Space S) : ¬T2Space (CopiesWithLimit j) := fun _ ↦
  h (isOpenEmbedding_pt (j := j) 0).isEmbedding.t2Space

omit [TopologicalSpace Z] in
/-- The copies are compact and open. -/
theorem not_nowhereLocallyCompactSpace [CompactSpace S] [Nonempty S] :
    ¬NowhereLocallyCompactSpace (CopiesWithLimit j) := fun h ↦ by
  have h0 := h.out _ (isCompact_range (continuous_pt (j := j) 0))
  rw [(isOpenEmbedding_pt (j := j) 0).isOpen_range.interior_eq] at h0
  exact (range_nonempty _).ne_empty h0

/-- The limit has no compact neighbourhood when `Z` has a nonisolated point. -/
theorem not_locallyCompactSpace [T1Space S] (hc : Continuous j) (hi : Function.Injective j)
    (hj : Avoids j) {z : Z} (hz : ¬IsOpen ({z} : Set Z)) :
    ¬LocallyCompactSpace (CopiesWithLimit j) := fun _ ↦ by
  obtain ⟨K, hK, hl, -⟩ := exists_compact_subset (isOpen_univ (X := CopiesWithLimit j))
    (mem_univ limit)
  obtain ⟨m, F, hF, hs⟩ := exists_subset_tail hj hK
  obtain ⟨N, hN, k, hk⟩ := (isOpen_iff.mp (isOpen_interior (s := K))).2 hl z
  refine hz (isOpen_singleton_iff_nhds_eq_pure z |>.mpr (le_antisymm ?_ (pure_le_nhds z)))
  have hcl : (j '' (F \ {z}))ᶜ ∈ 𝓝 (j z) :=
    ((hF.subset sdiff_subset).image j).isClosed.isOpen_compl.mem_nhds
      fun ⟨y, hy, he⟩ ↦ hy.2 (hi he)
  refine le_pure_iff.mpr ?_
  filter_upwards [hc.continuousAt (inter_mem hN hcl)] with y hy
  rcases hs (interior_subset (hk (max m k) (le_max_right _ _) _ hy.1)) with h | h | ⟨x, hx, n, h⟩
  · cases h
  · exact ((pt_mem_first.mp h).not_ge (le_max_left _ _)).elim
  · by_contra hne
    obtain rfl := hi (pt.inj h).1
    exact hy.2 ⟨y, ⟨hx, hne⟩, rfl⟩

omit [TopologicalSpace Z] in
/-- A tactic for the second player in the strong Choquet game on `S` gives one on the space. -/
theorem stronglyChoquetSpace (R : S → Set S → Set S → Prop)
    (step : ∀ x, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ R x U V)
    (win : ∀ (x : ℕ → S) (U : ℕ → Set S), (∀ n, U n ∈ 𝓝 (x n)) → Antitone U →
      (∀ n, ∃ V ∈ 𝓝 (x n), V ⊆ U n ∧ R (x n) (U n) V ∧ U (n + 1) ⊆ V) → ∃ y, ∀ n, y ∈ U n) :
    StronglyChoquetSpace (CopiesWithLimit j) := by
  refine StronglyChoquetSpace.tactic (fun _ x U V ↦ ∀ s m, x = pt s m →
    ∃ W, V = (fun t ↦ pt t m) '' W ∧ R s ((fun t ↦ pt t m) ⁻¹' U) W)
    (fun n x U hU ↦ ?_) fun x U hU hanti hp ↦ ?_
  · cases x with
    | limit => exact ⟨U, hU, Subset.rfl, fun s m h ↦ nomatch h⟩
    | pt s m =>
      obtain ⟨V, hV, hVU, hR⟩ := step s _ ((continuous_pt m).continuousAt hU)
      refine ⟨_, (isOpenEmbedding_pt m).image_mem_nhds.mpr hV, image_subset_iff.mpr hVU, ?_⟩
      rintro t k h
      obtain ⟨rfl, rfl⟩ := pt.inj h
      exact ⟨V, rfl, hR⟩
  by_cases h : ∀ n, x n = limit
  · exact ⟨limit, fun n ↦ h n ▸ mem_of_mem_nhds (hU n)⟩
  push Not at h
  obtain ⟨k, hk⟩ := h
  obtain ⟨s, m, hs⟩ : ∃ s m, x k = pt s m := by
    cases hx : x k with
    | limit => exact (hk hx).elim
    | pt s m => exact ⟨s, m, rfl⟩
  have hsub : U (k + 1) ⊆ range fun t ↦ pt t m := by
    obtain ⟨V, -, -, hR, hV⟩ := hp k
    obtain ⟨W, rfl, -⟩ := hR s m hs
    exact hV.trans (image_subset_range _ _)
  have hx (i : ℕ) : ∃ t, x (k + i) = pt t m := by
    cases i with
    | zero => exact ⟨s, hs⟩
    | succ i =>
      obtain ⟨t, ht⟩ := hsub (hanti (by omega : k + 1 ≤ k + (i + 1)) (mem_of_mem_nhds (hU _)))
      exact ⟨t, ht.symm⟩
  choose t ht using hx
  obtain ⟨y, hy⟩ := win t (fun i ↦ (fun t ↦ pt t m) ⁻¹' U (k + i))
    (fun i ↦ (continuous_pt m).continuousAt (ht i ▸ hU (k + i)))
    (fun a b hab ↦ preimage_mono (hanti (by omega))) fun i ↦ by
      obtain ⟨V, hV, hVU, hR, hs⟩ := hp (k + i)
      obtain ⟨W, rfl, hW⟩ := hR _ _ (ht i)
      rw [ht i, (isOpenEmbedding_pt m).image_mem_nhds] at hV
      refine ⟨W, hV, image_subset_iff.mp hVU, hW, fun z hz ↦ ?_⟩
      exact (pt_injective m).mem_set_image.mp (hs hz)
  refine ⟨pt y m, fun n ↦ ?_⟩
  exact hanti (by omega : n ≤ k + n) (hy n)

omit [TopologicalSpace Z] in
/-- The Rothberger property passes from `S` to the space. -/
theorem rothberger (h : Wins .point .one .sequence S) :
    Wins .point .one .sequence (CopiesWithLimit j) := by
  classical
  obtain ⟨A, _, hA⟩ := h.out
  have key (U : ℕ → Set (Set (CopiesWithLimit j))) : ∃ G : ℕ → Set (Set (CopiesWithLimit j)),
      (∀ n, Legal .point (U n)) → (∀ n, G n ⊆ U n ∧ Size.one.allows (G n)) ∧
        Covers .point (⋃ n, G n) := by
    by_cases hU : ∀ n, Legal .point (U n)
    swap
    · exact ⟨fun _ ↦ ∅, fun h ↦ (hU h).elim⟩
    have pick (n : ℕ) (x : CopiesWithLimit j) : ∃ u ∈ U n, x ∈ u := by
      obtain ⟨u, hu, hx⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, hx rfl⟩
    have row (m : ℕ) : ∃ f : ℕ → Set (CopiesWithLimit j), (∀ n, f n ∈ U (Nat.pair (m + 1) n)) ∧
        ∀ s, ∃ n, pt s m ∈ f n := by
      let V (n : ℕ) : Set (Set S) := preimage (fun s ↦ pt s m) '' U (Nat.pair (m + 1) n)
      have hV (n : ℕ) : Legal .point (V n) := by
        refine ⟨(hU _).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
        · rintro _ ⟨u, hu, rfl⟩
          exact ((hU _).2.1 u hu).preimage (continuous_pt m)
        · rintro _ ⟨s, rfl⟩
          obtain ⟨u, hu, hs⟩ := pick (Nat.pair (m + 1) n) (pt s m)
          exact ⟨_, mem_image_of_mem _ hu, singleton_subset_iff.mpr hs⟩
      obtain ⟨hs, hc⟩ := hA V hV
      choose v hv using fun n ↦ (hs n).2
      choose f hf hfv using fun n ↦ (hs n).1 (hv n ▸ mem_singleton (v n))
      refine ⟨f, hf, fun s ↦ ?_⟩
      obtain ⟨u, hu, hsu⟩ := hc {s} ⟨s, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      rw [hv n, mem_singleton_iff] at hn
      refine ⟨n, ?_⟩
      have : s ∈ (fun s ↦ pt s m) ⁻¹' f n := by
        rw [hfv n, ← hn]
        exact hsu rfl
      exact this
    choose f hf hcov using row
    choose p hp hpl using fun n ↦ pick n limit
    let F (n : ℕ) : Set (CopiesWithLimit j) := match n.unpair.1 with
      | 0 => p n
      | m + 1 => f m n.unpair.2
    refine ⟨fun n ↦ {F n}, fun _ ↦ ⟨fun n ↦ ⟨singleton_subset_iff.mpr ?_, _, rfl⟩, ?_⟩⟩
    · dsimp only [F]
      split
      · exact hp n
      · next m hm =>
        have h := hf m n.unpair.2
        rwa [show m + 1 = n.unpair.1 from hm.symm, Nat.pair_unpair] at h
    rintro _ ⟨x, rfl⟩
    cases x with
    | limit =>
      refine ⟨F 0, mem_iUnion.mpr ⟨0, rfl⟩, singleton_subset_iff.mpr ?_⟩
      simpa [F] using hpl 0
    | pt s m =>
      obtain ⟨n, hn⟩ := hcov m s
      refine ⟨F (Nat.pair (m + 1) n), mem_iUnion.mpr ⟨_, rfl⟩, singleton_subset_iff.mpr ?_⟩
      simpa only [F, Nat.unpair_pair] using hn
  choose G hG using key
  exact ⟨G, fun U V _ he ↦ by rw [show U = V from funext fun i ↦ he i trivial], hG⟩

omit [TopologicalSpace Z] in
/-- If each `j z` is a P-point, it has a neighbourhood missing any countable set. -/
theorem avoids_of_pPoint [T1Space S] (h : ∀ z, CountableInterFilter (𝓝 (j z))) :
    Avoids j := fun z D hD hz ↦ by
  have := h z
  refine ⟨⋂ d ∈ D, {d}ᶜ, (countable_bInter_mem hD).mpr fun d hd ↦
    isOpen_compl_singleton.mem_nhds fun h ↦ hz (h ▸ hd), disjoint_left.mpr fun x hx hd ↦ ?_⟩
  exact mem_iInter₂.mp hx x hd rfl

/-- The space is compactly generated if `S` is and each `j z` is a P-point. -/
theorem compactlyGeneratedSpace {S Z : Type} [TopologicalSpace S] {j : Z → S}
    (hj : ∀ z, CountableInterFilter (𝓝 (j z))) [CompactlyGeneratedSpace S] :
    CompactlyGeneratedSpace (CopiesWithLimit j) := by
  classical
  refine compactlyGeneratedSpace_of_isClosed fun C hC ↦
    isClosed_iff.mpr ⟨fun n ↦ ?_, fun hl z ↦ ?_⟩
  · refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
    exact hC K _ ((continuous_pt n).comp hf)
  have := hj z
  have hfin : ∃ m, ∀ n ≥ m, pt (j z) n ∉ C := by
    by_contra! hinf
    have hcl := hC (OnePoint ℕ) _
      (OnePoint.continuousMapMkNat _ _ (tendsto_limit (j := j) z)).continuous
    refine hl ?_
    change OnePoint.infty ∈ OnePoint.continuousMapMkNat _ _ (tendsto_limit (j := j) z) ⁻¹' C
    rw [← hcl.closure_eq, mem_closure_iff_frequently]
    have ht : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 OnePoint.infty) := by
      rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
      exact OnePoint.tendsto_coe_infty
    exact ht.frequently (frequently_atTop.mpr fun m ↦ by
      obtain ⟨n, hn, h⟩ := hinf m
      exact ⟨n, hn, h⟩)
  obtain ⟨m, hm⟩ := hfin
  have hC' (n : ℕ) : IsClosed {s | pt s n ∈ C} := by
    refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦ ?_
    exact hC K _ ((continuous_pt n).comp hf)
  refine ⟨⋂ n, {s | n ≥ m → pt s n ∉ C}, countable_iInter_mem.mpr fun n ↦ ?_, m,
    fun n hn s hs ↦ mem_iInter.mp hs n hn⟩
  by_cases hn : n ≥ m
  · exact mem_of_superset ((hC' n).isOpen_compl.mem_nhds (hm n hn)) fun s hs _ ↦ hs
  · exact mem_of_superset univ_mem fun s _ h ↦ (hn h).elim

end CopiesWithLimit

end TopologyByExample
