/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BernsteinExtension
public import TopologyByExample.Theorems.GroupableClosedSubspaces
public import TopologyByExample.Theorems.StrategicGroupable
import TopologyByExample.Operators.ExtensionGames
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.PSpaceGroupable
import TopologyByExample.Theorems.PSpaceProductGames
import TopologyByExample.Theorems.TargetSumsTransfers
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.PointGames

/-!
# Separation, category and selection principles for the Bernstein extension

The Bernstein extension of `X` by `N` is semiregular, strongly Choquet, Baire or nowhere locally
compact if and only if `N` is, for nonempty `X`. It is a continuous image of the product of three
spaces: the private sequence extension of `X`, the one-point Lindelöfication of the countable
ordinals, and `N`. So the results on products with a strategic factor give selection principles
for the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames SelectionPrinciples
open LadderTree (I)

universe u v

namespace BernsteinExtension

variable {X : Type u} {N : Type v} [TopologicalSpace X] [TopologicalSpace N]

/-! ### Separation -/

/-- The extension is `T₁` if and only if `X` and `N` are. -/
theorem t1Space_iff : T1Space (BernsteinExtension X N) ↔ T1Space X ∧ T1Space N := by
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_base (N := N)).isEmbedding.t1Space,
    (isOpenEmbedding_copy (X := X) (.inr (Classical.arbitrary I))).isEmbedding.t1Space⟩,
    fun ⟨_, _⟩ ↦ ⟨fun p ↦ ?_⟩⟩
  cases p with
  | base x => simpa using isClosedEmbedding_base.isClosedMap _ (isClosed_singleton (x := x))
  | copy j n => simpa using (isClosedEmbedding_copy j).isClosedMap _ (isClosed_singleton (x := n))

/-- The extension is `T₀` if and only if `X` and `N` are. -/
theorem t0Space_iff : T0Space (BernsteinExtension X N) ↔ T0Space X ∧ T0Space N := by
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_base (N := N)).isEmbedding.t0Space,
    (isOpenEmbedding_copy (X := X) (.inr (Classical.arbitrary I))).isEmbedding.t0Space⟩,
    fun ⟨_, _⟩ ↦ ⟨fun p q h ↦ ?_⟩⟩
  have hc (j : Index X) : p ∈ copies {j} ↔ q ∈ copies {j} :=
    h.mem_open_iff (isOpen_copies (N := N) {j})
  cases p with
  | base x =>
    cases q with
    | base y => exact congrArg base (isClosedEmbedding_base.isInducing.inseparable_iff.mp h).eq
    | copy j n => exact (base_notMem_copies ((hc j).mpr (by simp))).elim
  | copy i m =>
    cases q with
    | base y => exact (base_notMem_copies ((hc i).mp (by simp))).elim
    | copy j n =>
      obtain rfl : j = i := copy_mem_copies.mp ((hc i).mp (by simp))
      exact congrArg (copy j) ((isOpenEmbedding_copy j).isInducing.inseparable_iff.mp h).eq

/-- If the extension is Hausdorff, then so are `X` and `N`. -/
theorem t2Space_reflect [T2Space (BernsteinExtension X N)] : T2Space X ∧ T2Space N :=
  ⟨(isClosedEmbedding_base (N := N)).isEmbedding.t2Space,
    (isOpenEmbedding_copy (X := X) (.inr (Classical.arbitrary I))).isEmbedding.t2Space⟩

/-- A neighbourhood of a point of `X` contains a whole copy of `N`. -/
theorem exists_copy_subset {U : Set (BernsteinExtension X N)} (hU : IsOpen U) {x : X}
    (hx : base x ∈ U) : ∃ j, ∀ n, copy j n ∈ U := by
  by_contra! h
  exact uncountable_index ((countable_missed hU hx).mono fun a _ ↦ h (.inr a))

/-- A nonempty open set meets a copy of `N`. -/
theorem exists_copy_mem [Nonempty N] {U : Set (BernsteinExtension X N)} (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ j n, copy j n ∈ U := by
  obtain ⟨x | ⟨j, n⟩, h⟩ := hne
  · obtain ⟨j, hj⟩ := exists_copy_subset hU h
    exact ⟨j, Classical.arbitrary N, hj _⟩
  · exact ⟨j, n, h⟩

/-- The extension is semiregular if and only if `N` is. -/
theorem semiregularSpace_iff [Nonempty N] :
    SemiregularSpace (BernsteinExtension X N) ↔ SemiregularSpace N := by
  have hreg (j : Index X) (O : Set N) (hO : IsOpen O) :
      IsRegularOpen (copy j '' O : Set (BernsteinExtension X N)) ↔ IsRegularOpen O := by
    have he : interior (closure (copy j '' O : Set (BernsteinExtension X N))) =
        copy j '' interior (closure O) := by
      rw [(isClosedEmbedding_copy j).closure_image_eq]
      refine subset_antisymm ?_ (interior_maximal (image_mono interior_subset)
        ((isOpenEmbedding_copy j).isOpenMap _ isOpen_interior))
      intro p hp
      obtain ⟨n, -, rfl⟩ := interior_subset hp
      refine mem_image_of_mem _ (mem_interior.mpr ⟨copy j ⁻¹' interior (copy j '' closure O),
        fun m hm ↦ ?_, isOpen_interior.preimage (continuous_copy j), hp⟩)
      obtain ⟨m', hm', he⟩ := interior_subset hm
      cases he
      exact hm'
    rw [IsRegularOpen, he]
    exact (isOpenEmbedding_copy j).injective.image_injective.eq_iff
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩ <;> have hb := semiregularSpace_iff_isRegularOpen.mp h <;>
    refine semiregularSpace_iff_isRegularOpen.mpr
      (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  · intro n O hn hO
    let j : Index X := .inr (Classical.arbitrary I)
    obtain ⟨G, hG, hnG, hGO⟩ := hb.exists_subset_of_mem_open (mem_image_of_mem (copy j) hn)
      ((isOpenEmbedding_copy j).isOpenMap _ hO)
    have he : copy j '' (copy j ⁻¹' G : Set N) = G := by
      rw [image_preimage_eq_inter_range, inter_eq_left]
      exact hGO.trans (image_subset_range _ _)
    refine ⟨copy j ⁻¹' G, (hreg j _ (hG.isOpen.preimage (continuous_copy j))).mp
      (he.symm ▸ hG), hnG, fun m hm ↦ ?_⟩
    obtain ⟨m', hm', h⟩ := hGO hm
    cases h
    exact hm'
  · rintro (x | ⟨j, n⟩) U hp hU
    · let J : Set (Index X) := {j | (∀ n, copy j n ∈ U) ∧ ∀ q, j = .inl q → base q.1 ∈ U}
      let M : Set (BernsteinExtension X N) := base '' (base ⁻¹' U) ∪ copies J
      have hbase (z : X) : base z ∈ M ↔ base z ∈ U := by simp [M]
      have hcopy (j n) : copy j n ∈ M ↔ j ∈ J := by simp [M]
      have hM : IsOpen M := by
        refine ⟨by simpa only [preimage, hbase] using hU.1, fun j ↦ ?_, fun z hz ↦ ?_⟩
        · by_cases hj : j ∈ J <;> simp [preimage, hcopy, hj]
        · refine ((hU.2.2 z ((hbase z).mp hz)).union (K := {j | ∃ q, j = .inl q ∧ base q.1 ∉ U})
            ⟨⟨_, hU.1, (hbase z).mp hz, ?_⟩, ?_⟩).mono ?_
          · refine finite_empty.subset ?_
            rintro q ⟨h1, q', h2, h3⟩
            cases h2
            exact h3 h1
          · refine (small_of_finite _ finite_empty).mono ?_
            rintro a ⟨q', h2, h3⟩
            cases h2
          · rintro j ⟨n, hn⟩
            rw [hcopy] at hn
            by_contra hj
            simp only [mem_union, not_or, missed, mem_ofPred_eq, not_exists, not_not,
              not_and] at hj
            exact hn ⟨hj.1, hj.2⟩
      refine ⟨M, ?_, (hbase x).mpr hp, ?_⟩
      · refine subset_antisymm (fun p hp ↦ ?_) (interior_maximal subset_closure hM)
        have hcl (j n) (h : copy j n ∈ closure M) : j ∈ J := by
          obtain ⟨_, ⟨_, rfl, m, rfl⟩, hm⟩ :=
            mem_closure_iff.mp h _ (isOpen_copies {j}) (by simp)
          exact (hcopy _ _).mp hm
        cases p with
        | copy j n => exact (hcopy _ _).mpr (hcl j n (interior_subset hp))
        | base z =>
          by_contra hz
          obtain ⟨⟨W, hW, hzW, hf⟩, -⟩ :=
            (isOpen_iff.mp (isOpen_interior (s := closure M))).2.2 z hp
          refine infinite_univ (α := ℕ) ((hf.preimage (f := fun k ↦ (z, k))
            fun _ _ _ _ h ↦ congrArg Prod.snd h).subset fun k _ ↦
              ⟨hzW, Classical.arbitrary N, fun h ↦ ?_⟩)
          exact hz ((hbase z).mpr ((hcl _ _ (interior_subset h)).2 _ rfl))
      · rintro (z | ⟨j, n⟩) h
        · exact (hbase z).mp h
        · exact ((hcopy _ _).mp h).1 n
    · obtain ⟨G, hG, hn, hGU⟩ := hb.exists_subset_of_mem_open
        (show n ∈ copy j ⁻¹' U from hp) (hU.preimage (continuous_copy j))
      exact ⟨_, (hreg j _ hG.isOpen).mpr hG, mem_image_of_mem _ hn, image_subset_iff.mpr hGU⟩

/-- If `N` is nonempty, the extension is nowhere locally compact if and only if `N` is. -/
theorem nowhereLocallyCompactSpace_iff [Nonempty N] :
    NowhereLocallyCompactSpace (BernsteinExtension X N) ↔ NowhereLocallyCompactSpace N := by
  refine ⟨fun h ↦ ⟨fun K hK ↦ ?_⟩, fun h ↦ ⟨fun K hK ↦ ?_⟩⟩
  · let j : Index X := .inr (Classical.arbitrary I)
    have := h.out _ (hK.image (continuous_copy j))
    refine eq_empty_of_forall_notMem fun n hn ↦ ?_
    exact (this ▸ interior_maximal (image_mono interior_subset)
      ((isOpenEmbedding_copy j).isOpenMap _ isOpen_interior) (mem_image_of_mem _ hn) :
        copy j n ∈ (∅ : Set (BernsteinExtension X N)))
  · by_contra hne
    obtain ⟨j, n, hn⟩ := exists_copy_mem isOpen_interior (ne_empty_iff_nonempty.mp hne)
    have := h.out _ ((isClosedEmbedding_copy j).isCompact_preimage hK)
    exact (this ▸ interior_maximal (preimage_mono interior_subset)
      (isOpen_interior.preimage (continuous_copy j)) hn : n ∈ (∅ : Set N))

/-- The extension is a Baire space if and only if `N` is. -/
theorem baireSpace_iff [Nonempty N] : BaireSpace (BernsteinExtension X N) ↔ BaireSpace N := by
  refine ⟨fun h ↦ ⟨fun f ho hd ↦ ?_⟩, fun h ↦ ⟨fun f ho hd ↦ ?_⟩⟩
  · let j : Index X := .inr (Classical.arbitrary I)
    let g (n : ℕ) : Set (BernsteinExtension X N) := copy j '' f n ∪ (copies {j})ᶜ
    have := h.baire_property g (fun n ↦ ((isOpenEmbedding_copy j).isOpenMap _ (ho n)).union
      (isClopen_copy j).1.isOpen_compl) fun n p ↦ ?_
    · refine dense_iff_inter_open.mpr fun O hO ⟨n, hn⟩ ↦ ?_
      obtain ⟨_, ⟨m, hm, rfl⟩, hg⟩ := this.inter_open_nonempty _
        ((isOpenEmbedding_copy j).isOpenMap _ hO) ⟨_, mem_image_of_mem _ hn⟩
      refine ⟨m, hm, mem_iInter.mpr fun k ↦ ?_⟩
      rcases mem_iInter.mp hg k with ⟨m', hm', he⟩ | h
      · cases he
        exact hm'
      · exact (h (by simp)).elim
    · by_cases hp : p ∈ copies {j}
      · obtain ⟨_, rfl, m, rfl⟩ := hp
        exact closure_mono subset_union_left (image_closure_subset_closure_image
          (continuous_copy j) (mem_image_of_mem _ (hd n m)))
      · exact subset_closure (Or.inr hp)
  · refine dense_iff_inter_open.mpr fun U hU hne ↦ ?_
    obtain ⟨j, n, hn⟩ := exists_copy_mem hU hne
    have := dense_iInter_of_isOpen_nat (fun k ↦ (ho k).preimage (continuous_copy j))
      fun k ↦ (hd k).preimage (isOpenEmbedding_copy j).isOpenMap
    obtain ⟨m, hm, hg⟩ := this.inter_open_nonempty _ (hU.preimage (continuous_copy j)) ⟨n, hn⟩
    exact ⟨copy j m, hm, by simpa using hg⟩

/-! ### The strong Choquet game -/

/-- The second player wins the strong Choquet game on the extension by waiting until a point of a
copy of `N` is marked, and then following a strategy in that copy. -/
theorem stronglyChoquetSpace_of [Nonempty N] [h : StronglyChoquetSpace N] :
    StronglyChoquetSpace (BernsteinExtension X N) := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let n₀ := Classical.arbitrary N
  let far (p : BernsteinExtension X N × Set (BernsteinExtension X N)) : Prop :=
    p.1 ∉ range base
  let f (j : Index X) (p : BernsteinExtension X N × Set (BernsteinExtension X N)) : N × Set N :=
    (toCopy j n₀ p.1, copy j ⁻¹' p.2)
  -- the answer at stage `n` when the first point outside `X` was marked at stage `m`
  let A (q : ℕ → BernsteinExtension X N × Set (BernsteinExtension X N)) (n : ℕ) :
      Set (BernsteinExtension X N) := (q n).2 ∩ {p | ∀ m ≤ n, (∀ i < m, ¬far (q i)) → far (q m) →
        ∀ j k, (q n).1 = copy j k → ∃ l, p = copy j l ∧
          l ∈ V (n - m) (past (fun i ↦ f j (q (i + m))) (n - m)) (f j (q n))}
  have hcongr (q q') (n) (hq : ∀ i ≤ n, q i = q' i) : A q n = A q' n := by
    have hpast (m) (hm : m ≤ n) (j) : past (fun i ↦ f j (q (i + m))) (n - m) =
        past (fun i ↦ f j (q' (i + m))) (n - m) := funext fun i ↦ by
      change f j (q (i + m)) = f j (q' (i + m))
      rw [hq _ (by omega)]
    simp only [A, hq n le_rfl]
    congr 1
    ext p
    refine forall₂_congr fun m hm ↦ ?_
    simp only [hq m hm, hpast m hm]
    refine imp_congr_left (forall₂_congr fun i hi ↦ ?_)
    rw [hq i (hi.le.trans hm)]
  let full (n : ℕ) (t : Fin n → BernsteinExtension X N × Set (BernsteinExtension X N)) (p) :
      ℕ → BernsteinExtension X N × Set (BernsteinExtension X N) :=
    fun i ↦ if hi : i < n then t ⟨i, hi⟩ else p
  have hsub (q n) : A q n ⊆ (q n).2 := inter_subset_left
  refine ⟨fun n t p ↦ A (full n t p) n, fun n t p hp ↦ ?_, fun p hp hs ↦ ?_⟩
  · have hn : full n t p n = p := by simp [full]
    refine ⟨?_, fun z hz ↦ hn ▸ hsub _ _ hz⟩
    refine inter_mem (by rwa [hn]) ?_
    rw [hn]
    cases hp1 : p.1 with
    | base x => simp
    | copy j k =>
      by_cases hm : ∃ m ≤ n, (∀ i < m, ¬far (full n t p i)) ∧ far (full n t p m)
      · obtain ⟨m, hmn, hm1, hm2⟩ := hm
        have hfp : (f j p).2 ∈ 𝓝 (f j p).1 := by
          change copy j ⁻¹' p.2 ∈ 𝓝 (toCopy j n₀ p.1)
          rw [hp1, toCopy_copy]
          exact (continuous_copy j).continuousAt.preimage_mem_nhds (hp1 ▸ hp)
        have hmem := (hv (n - m) (past (fun i ↦ f j (full n t p (i + m))) (n - m)) (f j p) hfp).1
        have hfk : (f j p).1 = k := by
          change toCopy j n₀ p.1 = k
          rw [hp1, toCopy_copy]
        rw [hfk] at hmem
        refine mem_of_superset ((isOpenEmbedding_copy j).isOpenMap.image_mem_nhds hmem) ?_
        rintro _ ⟨l, hl, rfl⟩ m' hm' h1 h2 j' k' he
        cases he
        obtain rfl : m' = m := by
          rcases lt_trichotomy m' m with h | h | h
          · exact (hm1 _ h h2).elim
          · exact h
          · exact (h1 _ h hm2).elim
        exact ⟨l, rfl, hl⟩
      · refine univ_mem' fun q m hmn h1 h2 ↦ (hm ⟨m, hmn, h1, h2⟩).elim
  · have hfull (n) : A (full n (past p n) (p n)) n = A p n := hcongr _ _ _ fun i hi ↦ by
      by_cases h : i < n
      · simp [full, h, past]
      · obtain rfl : i = n := le_antisymm hi (not_lt.mp h)
        simp [full]
    replace hs (n) : (p (n + 1)).2 ⊆ A p n := hfull n ▸ hs n
    have hanti : Antitone fun n ↦ (p n).2 := antitone_nat_of_succ_le fun n ↦
      (hs n).trans (hsub _ _)
    by_cases hx : ∃ m, far (p m)
    · let m := Nat.find hx
      have hm1 : ∀ i < m, ¬far (p i) := fun i hi ↦ Nat.find_min hx hi
      have hm2 : far (p m) := Nat.find_spec hx
      obtain ⟨j, k, hjk⟩ : ∃ j k, (p m).1 = copy j k := by
        cases h : (p m).1 with
        | base x => exact (hm2 ⟨x, h.symm⟩).elim
        | copy j k => exact ⟨j, k, rfl⟩
      have key (n) (k) (hn : (p (n + m)).1 = copy j k) : ∀ z ∈ (p (n + m + 1)).2,
          ∃ l, z = copy j l ∧ l ∈ V n (past (fun i ↦ f j (p (i + m))) n) (f j (p (n + m))) := by
        intro z hz
        have := (hs _ hz).2 m (Nat.le_add_left _ _) hm1 hm2 j k hn
        rwa [Nat.add_sub_cancel] at this
      have hall (n) : ∃ k, (p (n + m)).1 = copy j k := by
        induction n with
        | zero => exact ⟨k, by rwa [zero_add]⟩
        | succ n ih =>
          obtain ⟨k, hk⟩ := ih
          rw [Nat.add_right_comm]
          obtain ⟨l, hl, -⟩ := key n k hk _ (mem_of_mem_nhds (hp _))
          exact ⟨l, hl⟩
      obtain ⟨l, hl⟩ := hw (fun i ↦ f j (p (i + m))) (fun n ↦ by
        obtain ⟨k, hk⟩ := hall n
        change copy j ⁻¹' (p (n + m)).2 ∈ 𝓝 (toCopy j n₀ (p (n + m)).1)
        rw [hk, toCopy_copy]
        exact (continuous_copy j).continuousAt.preimage_mem_nhds (hk ▸ hp _)) fun n l hl ↦ by
          obtain ⟨k, hk⟩ := hall n
          have hl' : copy j l ∈ (p (n + m + 1)).2 := by
            rw [Nat.add_right_comm]
            exact hl
          obtain ⟨l', he, h'⟩ := key n k hk _ hl'
          cases he
          exact h'
      exact ⟨copy j l, fun n ↦ hanti (Nat.le_add_right n m) (hl n)⟩
    · push Not at hx
      have hb (n) : ∃ x, (p n).1 = base x := by
        obtain ⟨x, h⟩ := not_not.mp (hx n)
        exact ⟨x, h.symm⟩
      have hc (n) : {a | .inr a ∈ missed (interior (p n).2)}.Countable := by
        obtain ⟨x, h⟩ := hb n
        exact countable_missed isOpen_interior (x := x) (h ▸ mem_interior_iff_mem_nhds.mpr (hp n))
      by_contra! h
      refine uncountable_index ((countable_iUnion hc).mono fun a _ ↦ ?_)
      obtain ⟨n, hn⟩ := h (copy (.inr a) n₀)
      exact mem_iUnion.mpr ⟨n, n₀, fun h ↦ hn (interior_subset h)⟩

/-- The extension is strongly Choquet if and only if `N` is. -/
theorem stronglyChoquetSpace_iff [Nonempty N] :
    StronglyChoquetSpace (BernsteinExtension X N) ↔ StronglyChoquetSpace N :=
  ⟨fun _ ↦ .of_retract (continuous_copy (X := X) (.inr (Classical.arbitrary I)))
    (continuous_toCopy _ (Classical.arbitrary N)) (toCopy_copy _ _),
    fun _ ↦ stronglyChoquetSpace_of⟩

/-! ### Selection principles -/

section Games

variable {k : Kind} {r : Size} {m : Memory}

/-- A continuous surjection through which targets lift carries cover games to its codomain. -/
private theorem wins_of_lift {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (h : Wins k r m A) {f : A → B} (hf : Continuous f) (g : Set B → Set A)
    (hg : ∀ s, k.target s → k.target (g s) ∧ s ⊆ f '' g s) (hs : Function.Surjective f) :
    Wins k r m B := by
  classical
  choose σ hσ using hs
  refine h.simulate g (fun s hs ↦ (hg s hs).1) fun U hU ↦
    ⟨(fun u ↦ f ⁻¹' u) '' U, ⟨hU.1.image _, ?_, ?_, fun s hs ↦ ?_⟩, fun v ↦ σ ⁻¹' v, ?_, ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hU.2.1 u hu).preimage hf
  · rintro hk ⟨u, hu, he⟩
    refine hU.2.2.1 hk ((eq_univ_of_forall fun y ↦ ?_ : u = univ) ▸ hu)
    have : σ y ∈ f ⁻¹' u := (Set.ext_iff.mp he (σ y)).mpr trivial
    rwa [mem_preimage, hσ] at this
  · obtain ⟨u, hu, hsu⟩ := hU.2.2.2 (f '' s) (Kind.target_image hf hs)
    exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp hsu⟩
  · rintro _ ⟨u, hu, rfl⟩
    change (f ∘ σ) ⁻¹' u ∈ U
    rwa [show f ∘ σ = id from funext hσ]
  · rintro s hs _ ⟨u, hu, rfl⟩ hsu y hy
    obtain ⟨a, ha, rfl⟩ := (hg s hs).2 hy
    change f (σ (f a)) ∈ u
    rw [hσ]
    exact hsu ha

/-- A closed subspace inherits cover games. -/
private theorem wins_closed {A B : Type*}
    [TopologicalSpace A] [TopologicalSpace B] (h : Wins k r m B) {i : A → B}
    (hi : IsClosedEmbedding i) : Wins k r m A := by
  have hpre (u : Set A) : i ⁻¹' (i '' uᶜ)ᶜ = u := by
    rw [preimage_compl, preimage_image_eq _ hi.injective, compl_compl]
  refine h.simulate (image i) (fun _ ↦ Kind.target_image hi.continuous) fun U hU ↦
    ⟨(fun u ↦ (i '' uᶜ)ᶜ) '' U, ⟨hU.1.image _, ?_, ?_, fun s hs ↦ ?_⟩, fun v ↦ i ⁻¹' v, ?_, ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hi.isClosedMap _ (hU.2.1 u hu).isClosed_compl).isOpen_compl
  · rintro hk ⟨u, hu, he⟩
    refine hU.2.2.1 hk ?_
    rw [← hpre u, show (i '' uᶜ)ᶜ = univ from he, preimage_univ] at hu
    exact hu
  · obtain ⟨u, hu, hsu⟩ : ∃ u ∈ U, i ⁻¹' s ⊆ u := by
      cases k with
      | point =>
        obtain ⟨y, rfl⟩ := hs
        by_cases hy : y ∈ range i
        · obtain ⟨x, rfl⟩ := hy
          exact hU.2.2.2 _ ⟨x, by ext; simp [hi.injective.eq_iff]⟩
        · obtain ⟨u, hu⟩ := hU.1
          exact ⟨u, hu, fun x hx ↦ (hy ⟨x, hx⟩).elim⟩
      | omega => exact hU.2.2.2 _ (Set.Finite.preimage hi.injective.injOn hs)
      | compact => exact hU.2.2.2 _ (hi.isCompact_preimage hs)
    refine ⟨_, mem_image_of_mem _ hu, ?_⟩
    rintro _ hp ⟨x, hx, rfl⟩
    exact hx (hsu hp)
  · rintro _ ⟨u, hu, rfl⟩
    change i ⁻¹' (i '' uᶜ)ᶜ ∈ U
    rwa [hpre]
  · exact fun s _ v _ h ↦ image_subset_iff.mp h

/-- If the second player wins a cover game on the extension, then also on `X`. -/
theorem wins_left (h : Wins k r m (BernsteinExtension X N)) : Wins k r m X :=
  wins_closed h isClosedEmbedding_base

/-- If the second player wins a cover game on the extension, then also on `N`. -/
theorem wins_right (h : Wins k r m (BernsteinExtension X N)) : Wins k r m N :=
  wins_closed h (isClosedEmbedding_copy (.inr (Classical.arbitrary I)))

/-- The product of which the extension is a continuous image. -/
private abbrev Cover (X : Type u) (N : Type v) :=
  FiniteLeafExtension X × N × Fortissimo I × Bool

/-- On one half of the product the last-but-one coordinate is ignored, on the other half the
leaves. -/
private def collapse : Cover X N → BernsteinExtension X N
  | (.base x, _, _, true) => base x
  | (.leaf q, n, _, true) => copy (.inl q) n
  | (y, n, c, false) => match c with
    | .point => base (FiniteLeafExtension.proj y)
    | .some a => copy (.inr a) n

omit [TopologicalSpace X] [TopologicalSpace N] in
private theorem collapse_point (y : FiniteLeafExtension X) (n : N) :
    collapse (y, n, .point, false) = base (FiniteLeafExtension.proj y) := by
  cases y <;> rfl

omit [TopologicalSpace X] [TopologicalSpace N] in
private theorem collapse_some (y : FiniteLeafExtension X) (n : N) (a : I) :
    collapse (y, n, .some a, false) = copy (.inr a) n := by
  cases y <;> rfl

private theorem continuous_collapse : Continuous (collapse : Cover X N → _) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr ?_
  have key (P : Set (FiniteLeafExtension X)) (Q : Set N) (R : Set (Fortissimo I)) (b : Bool)
      (hP : IsOpen P) (hQ : IsOpen Q) (hR : IsOpen R) (y n c) (hy : y ∈ P) (hn : n ∈ Q)
      (hc : c ∈ R) (h : ∀ y ∈ P, ∀ n ∈ Q, ∀ c ∈ R, collapse (y, n, c, b) ∈ U) :
      collapse ⁻¹' U ∈ 𝓝 (y, n, c, b) :=
    mem_of_superset ((hP.prod (hQ.prod (hR.prod (isOpen_discrete {b})))).mem_nhds
      ⟨hy, hn, hc, rfl⟩) fun ⟨y, n, c, _⟩ ⟨h1, h2, h3, h4⟩ ↦ by
        cases h4
        exact h y h1 n h2 c h3
  rintro ⟨y, n, c, b⟩ hp
  cases b with
  | true =>
    cases y with
    | base x =>
      obtain ⟨⟨W, hW, hxW, hf⟩, -⟩ := hU.2.2 x hp
      refine key _ univ univ _ (FiniteLeafExtension.open_basic (hW.inter hU.1) hf) isOpen_univ
        isOpen_univ _ _ _ (FiniteLeafExtension.base_mem.mpr ⟨hxW, hp⟩) trivial trivial ?_
      rintro (z | q) hz m - c -
      · exact (FiniteLeafExtension.base_mem.mp hz).2
      · obtain ⟨h1, h2⟩ := FiniteLeafExtension.leaf_mem.mp hz
        by_contra h
        exact h2 ⟨h1.1, m, h⟩
    | leaf q =>
      refine key {.leaf q} _ univ _ (FiniteLeafExtension.clopen_leaf q).isOpen (hU.2.1 (.inl q))
        isOpen_univ _ _ _ rfl hp trivial ?_
      rintro _ rfl m hm c -
      exact hm
  | false =>
    cases c with
    | point =>
      have hx : base (FiniteLeafExtension.proj y) ∈ U := by
        rwa [mem_preimage, collapse_point] at hp
      refine key (FiniteLeafExtension.proj ⁻¹' (base ⁻¹' U)) univ
        {c | ∀ a, c = .some a → a ∉ {a | .inr a ∈ missed U}} _
        (hU.1.preimage FiniteLeafExtension.continuous_proj) isOpen_univ
        (Fortissimo.isOpen_iff.mpr fun _ ↦ (countable_missed hU hx).mono fun a ha ↦ ?_)
        _ _ _ hx trivial (fun a h ↦ (Fortissimo.point_ne_some a h).elim) ?_
      · by_contra h
        exact ha fun b hb ↦ by rwa [← Fortissimo.some_inj.mp hb]
      · rintro z hz m - (_ | a) hc
        · exact (collapse_point z m).symm ▸ hz
        · refine (collapse_some z m a).symm ▸ ?_
          by_contra h
          exact hc a rfl ⟨m, h⟩
    | coe a =>
      rw [mem_preimage, collapse_some] at hp
      refine key univ _ {.some a} _ isOpen_univ (hU.2.1 (.inr a))
        (Fortissimo.isOpen_singleton_some a) _ _ _ trivial hp rfl ?_
      rintro z - m hm _ rfl
      exact (collapse_some z m a).symm ▸ hm

omit [TopologicalSpace X] [TopologicalSpace N] in
private theorem surjective_collapse [Nonempty X] [Nonempty N] :
    Function.Surjective (collapse : Cover X N → _) := by
  rintro (x | ⟨q | a, n⟩)
  · exact ⟨(.base x, Classical.arbitrary N, .point, true), rfl⟩
  · exact ⟨(.leaf q, n, .point, true), rfl⟩
  · exact ⟨(.base (Classical.arbitrary X), n, .some a, false), rfl⟩

variable [Nonempty X] [Nonempty N]

private theorem wins_point (h : Wins .point r m (Cover X N)) :
    Wins .point r m (BernsteinExtension X N) := by
  choose g hg using (surjective_collapse : Function.Surjective (collapse : Cover X N → _))
  refine wins_of_lift h continuous_collapse (image g) ?_ surjective_collapse
  rintro _ ⟨y, rfl⟩
  exact ⟨⟨g y, image_singleton⟩, by simp [hg]⟩

private theorem wins_omega (h : Wins .omega r m (Cover X N)) :
    Wins .omega r m (BernsteinExtension X N) := by
  choose g hg using (surjective_collapse : Function.Surjective (collapse : Cover X N → _))
  refine wins_of_lift h continuous_collapse (image g) (fun s hs ↦ ⟨Set.Finite.image g hs, ?_⟩)
    surjective_collapse
  intro y hy
  exact ⟨g y, mem_image_of_mem g hy, hg y⟩

private theorem strategic_rest : Wins .point r .history (Fortissimo I × Bool) := by
  have h : Wins .point .one .history (Fortissimo I × Bool) :=
    TargetTransfers.prod_history fortissimo markov_of_countable.strategic
  cases r with
  | one => exact h
  | fin => exact h.finite

omit [Nonempty N] in
private theorem strategic_right (h : Wins .point r .history N) :
    Wins .point r .history (N × Fortissimo I × Bool) :=
  TargetTransfers.prod_history h strategic_rest

/-- The extension is strategically Menger if and only if `X` and `N` are. -/
theorem strategicMenger_iff : Wins .point .fin .history (BernsteinExtension X N) ↔
    Wins .point .fin .history X ∧ Wins .point .fin .history N :=
  ⟨fun h ↦ ⟨wins_left h, wins_right h⟩, fun h ↦ wins_point (TargetTransfers.prod_history
    (FiniteLeafExtension.wins_fin_iff.mpr h.1) (strategic_right h.2))⟩

/-- The point `ω`-cover games pass to the extension if the second player has a winning strategy in
the point-cover game on `N`. -/
theorem wins_omega_of_right (h : Wins .omega r .sequence X) (hN : Wins .point r .history N) :
    Wins .omega r .sequence (BernsteinExtension X N) :=
  wins_omega ((wins_iff (Homeomorph.prodComm _ _)).mp (TargetTransfers.prod_omega
    (strategic_right hN) (FiniteLeafExtension.wins_omega_iff.mpr h)))

/-- The extension is ω-Menger if `X` is strategically Menger and `N` is ω-Menger. -/
theorem omegaMenger_of_left (h : Wins .point .fin .history X) (hN : Wins .omega .fin .sequence N) :
    Wins .omega .fin .sequence (BernsteinExtension X N) :=
  wins_omega (TargetTransfers.prod_omega (FiniteLeafExtension.wins_fin_iff.mpr h)
    ((wins_iff (Homeomorph.prodComm _ _)).mp (TargetTransfers.prod_omega strategic_rest hN)))

omit [Nonempty X] [Nonempty N] in
/-- If the extension has groupable ω-subcovers, then so does `X`. -/
theorem omegaChooseGroupable_left (h : OmegaChooseGroupable (BernsteinExtension X N)) :
    OmegaChooseGroupable X := h.of_isClosedEmbedding isClosedEmbedding_base

omit [Nonempty X] [Nonempty N] in
/-- If the extension has groupable ω-subcovers, then so does `N`. -/
theorem omegaChooseGroupable_right (h : OmegaChooseGroupable (BernsteinExtension X N)) :
    OmegaChooseGroupable N :=
  h.of_isClosedEmbedding (isClosedEmbedding_copy (.inr (Classical.arbitrary I)))

end Games

/-- The part of an open cover needed for the points of `X`: from each cover in a sequence select
according to a rule for `X`, and only countably many copies of `N` remain. -/
private theorem exists_lift [Nonempty X] {U : Set (Set (BernsteinExtension X N))}
    (hU : Legal .point U) :
    Legal .point {W : Set X | IsOpen W ∧ ∃ u ∈ U, base '' W ⊆ u ∧
      {j : Index X | j ∈ missed u ∧ ∀ q, j = .inl q → q.1 ∈ W}.Countable} := by
  have hcov (x : X) : ∃ W : Set X, (IsOpen W ∧ ∃ u ∈ U, base '' W ⊆ u ∧
      {j : Index X | j ∈ missed u ∧ ∀ q, j = .inl q → q.1 ∈ W}.Countable) ∧ x ∈ W := by
    obtain ⟨u, hu, hx⟩ := hU.2.2.2 {base x} ⟨_, rfl⟩
    have ho := hU.2.1 u hu
    obtain ⟨⟨W, hW, hxW, hf⟩, hs⟩ := ho.2.2 x (hx rfl)
    refine ⟨W ∩ base ⁻¹' u, ⟨hW.inter ho.1, u, hu, image_subset_iff.mpr inter_subset_right, ?_⟩,
      hxW, hx rfl⟩
    refine ((hf.countable.image Sum.inl).union (hs.countable.image Sum.inr)).mono ?_
    rintro (q | a) ⟨h1, h2⟩
    · exact Or.inl ⟨q, ⟨(h2 q rfl).1, h1⟩, rfl⟩
    · exact Or.inr ⟨a, h1, rfl⟩
  refine ⟨?_, fun W hW ↦ hW.1, fun h ↦ (h rfl).elim, ?_⟩
  · obtain ⟨W, hW, -⟩ := hcov (Classical.arbitrary X)
    exact ⟨W, hW⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨W, hW, hx⟩ := hcov x
    exact ⟨W, hW, singleton_subset_iff.mpr hx⟩

/-- The Menger and Rothberger properties hold for the extension if and only if they hold for `X`
and `N`. -/
theorem wins_point_iff {r : Size} [Nonempty X] :
    Wins .point r .sequence (BernsteinExtension X N) ↔
      Wins .point r .sequence X ∧ Wins .point r .sequence N := by
  classical
  refine ⟨fun h ↦ ⟨wins_left h, wins_right h⟩, fun ⟨⟨F, _, hF⟩, ⟨G, _, hG⟩⟩ ↦ ?_⟩
  have select (U : ℕ → Set (Set (BernsteinExtension X N))) (hU : ∀ n, Legal .point (U n)) :
      ∃ S : ℕ → Set (Set (BernsteinExtension X N)), (∀ n, S n ⊆ U n ∧ r.allows (S n)) ∧
        Covers .point (⋃ n, S n) := by
    -- first cover the points of `X`
    obtain ⟨hs, hc⟩ := hF (fun n ↦ {W : Set X | IsOpen W ∧ ∃ u ∈ U (Nat.pair 0 n), base '' W ⊆ u ∧
      {j : Index X | j ∈ missed u ∧ ∀ q, j = .inl q → q.1 ∈ W}.Countable})
      fun n ↦ exists_lift (hU _)
    generalize F _ = A at hs hc
    have hex (n) (W) (hW : W ∈ A n) := ((hs n).1 hW).2
    choose! u hu hWu hcount using hex
    obtain ⟨j, hj⟩ : ∃ j : ℕ → Index X, {i | ∀ n, ∀ W ∈ A n, i ∈ missed (u n W)} ⊆ range j := by
      refine countable_iff_exists_subset_range.mp ?_
      have hAc (n) : (A n).Countable := by
        have := (hs n).2
        cases r with
        | one => obtain ⟨W, h⟩ := this; exact h ▸ countable_singleton W
        | fin => exact this.countable
      refine (countable_iUnion fun n ↦ (hAc n).biUnion fun W hW ↦ hcount n W hW).mono
        fun i hi ↦ ?_
      let x : X := match i with
        | .inl q => q.1
        | .inr _ => Classical.arbitrary X
      obtain ⟨W, hW, hx⟩ := hc {x} ⟨x, rfl⟩
      obtain ⟨n, hW⟩ := mem_iUnion.mp hW
      refine mem_iUnion.mpr ⟨n, mem_biUnion hW ⟨hi n W hW, ?_⟩⟩
      rintro q rfl
      exact hx rfl
    -- then cover the remaining copies one after the other
    have hN (i n : ℕ) : Legal .point ((fun u ↦ copy (j i) ⁻¹' u) '' U (Nat.pair (i + 1) n)) := by
      refine ⟨(hU _).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact ((hU _).2.1 u hu).2.1 _
      · rintro _ ⟨n, rfl⟩
        obtain ⟨u, hu, hn⟩ := (hU _).2.2.2 {copy (j i) n} ⟨_, rfl⟩
        exact ⟨_, mem_image_of_mem _ hu, singleton_subset_iff.mpr (hn rfl)⟩
    choose hs' hc' using fun i ↦ hG _ (hN i)
    generalize hB : (fun i ↦ G fun n ↦ (fun u ↦ copy (j i) ⁻¹' u) '' U (Nat.pair (i + 1) n)) = B
    replace hs' := fun i ↦ congrFun hB i ▸ hs' i
    replace hc' := fun i ↦ congrFun hB i ▸ hc' i
    choose! v hv hve using fun i n W (hW : W ∈ B i n) ↦ (hs' i n).1 hW
    let S (i n : ℕ) : Set (Set (BernsteinExtension X N)) := match i with
      | 0 => u n '' A n
      | i + 1 => v i n '' B i n
    have hS (i n) : S i n ⊆ U (Nat.pair i n) ∧ r.allows (S i n) := by
      cases i with
      | zero => exact ⟨image_subset_iff.mpr fun W hW ↦ hu n W hW, push_size _ (hs n).2⟩
      | succ i => exact ⟨image_subset_iff.mpr fun W hW ↦ hv i n W hW, push_size _ (hs' i n).2⟩
    refine ⟨fun m ↦ S (Nat.unpair m).1 (Nat.unpair m).2, fun m ↦ ?_, ?_⟩
    · have := hS (Nat.unpair m).1 (Nat.unpair m).2
      rwa [Nat.pair_unpair] at this
    · have hmem {i n w} (h : w ∈ S i n) :
          w ∈ ⋃ m, S (Nat.unpair m).1 (Nat.unpair m).2 :=
        mem_iUnion.mpr ⟨Nat.pair i n, by rwa [Nat.unpair_pair]⟩
      have hzero (n W) (hW : W ∈ A n) (p) (hp : p ∈ u n W) :
          ∃ w ∈ ⋃ m, S (Nat.unpair m).1 (Nat.unpair m).2, ({p} : Set _) ⊆ w :=
        ⟨u n W, hmem (i := 0) (mem_image_of_mem _ hW), singleton_subset_iff.mpr hp⟩
      rintro _ ⟨x | ⟨i, n⟩, rfl⟩
      · obtain ⟨W, hW, hx⟩ := hc {x} ⟨x, rfl⟩
        obtain ⟨n, hW⟩ := mem_iUnion.mp hW
        exact hzero n W hW _ (hWu n W hW (mem_image_of_mem _ (hx rfl)))
      · by_cases h : ∀ n, ∀ W ∈ A n, i ∈ missed (u n W)
        · obtain ⟨l, rfl⟩ := hj h
          obtain ⟨W, hW, hn⟩ := hc' l {n} ⟨n, rfl⟩
          obtain ⟨m, hW⟩ := mem_iUnion.mp hW
          refine ⟨v l m W, hmem (i := l + 1) (mem_image_of_mem _ hW), ?_⟩
          have := hve l m W hW
          rw [← this] at hn
          exact singleton_subset_iff.mpr (hn rfl)
        · push Not at h
          obtain ⟨m, W, hW, hi⟩ := h
          exact hzero m W hW _ (by_contra fun h ↦ hi ⟨n, h⟩)
  choose! S hS using select
  exact ⟨S, fun U V n he ↦ by rw [funext fun i ↦ he i trivial], hS⟩

/-- The extension is Lindelöf if and only if `X` and `N` are. -/
theorem lindelofSpace_iff [Nonempty X] : LindelofSpace (BernsteinExtension X N) ↔
    LindelofSpace X ∧ LindelofSpace N := by
  refine ⟨fun _ ↦ ⟨(isClosedEmbedding_base (N := N)).LindelofSpace,
    (isClosedEmbedding_copy (X := X) (.inr (Classical.arbitrary I))).LindelofSpace⟩,
    fun ⟨_, _⟩ ↦ ⟨isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩⟩
  obtain ⟨T, hT, hcov⟩ : ∃ T : Set ι, T.Countable ∧
      {j | ∀ i ∈ T, j ∈ missed (U i)}.Countable ∧ range base ⊆ ⋃ i ∈ T, U i := by
    have hex (x : X) := mem_iUnion.mp (hc (mem_univ (base x)))
    choose i hi using hex
    choose W hW hxW hf using fun x ↦ ((ho (i x)).2.2 x (hi x)).1
    obtain ⟨S, hS, hcS⟩ := isLindelof_univ.elim_countable_subcover
      (fun x ↦ W x ∩ base ⁻¹' U (i x)) (fun x ↦ (hW x).inter (ho _).1)
      fun x _ ↦ mem_iUnion.mpr ⟨x, hxW x, hi x⟩
    refine ⟨i '' S, hS.image i, ?_, ?_⟩
    · refine (hS.biUnion fun x _ ↦ ((hf x).countable.image Sum.inl).union
        ((countable_missed (ho _) (hi x)).image Sum.inr)).mono fun j hj ↦ ?_
      let y : X := match j with
        | .inl q => q.1
        | .inr _ => Classical.arbitrary X
      obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp (hcS (mem_univ y))
      refine mem_biUnion hx ?_
      have := hj _ (mem_image_of_mem i hx)
      cases j with
      | inl q => exact Or.inl ⟨q, ⟨hy.1, this⟩, rfl⟩
      | inr a => exact Or.inr ⟨a, this, rfl⟩
    · rintro _ ⟨x, rfl⟩
      obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hcS (mem_univ x))
      exact mem_biUnion (mem_image_of_mem i hz) hx.2
  have hcopy (j : Index X) : ∃ S : Set ι, S.Countable ∧ range (copy j) ⊆ ⋃ i ∈ S, U i := by
    obtain ⟨S, hS, h⟩ := (isLindelof_range (continuous_copy (N := N) j)).elim_countable_subcover
      U ho ((subset_univ _).trans hc)
    exact ⟨S, hS, h⟩
  choose S hS hSc using hcopy
  refine ⟨T ∪ ⋃ j ∈ {j | ∀ i ∈ T, j ∈ missed (U i)}, S j,
    hT.union (hcov.1.biUnion fun j _ ↦ hS j), ?_⟩
  rintro (x | ⟨j, n⟩) -
  · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hcov.2 (mem_range_self x))
    exact mem_biUnion (Or.inl hi) hx
  · by_cases h : ∀ i ∈ T, j ∈ missed (U i)
    · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hSc j (mem_range_self n))
      exact mem_biUnion (Or.inr (mem_biUnion h hi)) hx
    · push Not at h
      obtain ⟨i, hi, hj⟩ := h
      exact mem_biUnion (Or.inl hi) (by_contra fun h ↦ hj ⟨n, h⟩)

end BernsteinExtension

end TopologyByExample
