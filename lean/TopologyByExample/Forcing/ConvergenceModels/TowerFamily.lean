/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TowerTreeCompactum
import Mathlib.Data.Nat.Nth

/-!
# Large separable sequentially compact compacta from tower families

A tower family is a family of infinite sets of naturals, any two of which are almost nested or
almost disjoint, such that every subfamily with a lower bound in the family for almost inclusion has
a greatest one, together with more than `𝔠` chains in the family, any two of which contain almost
disjoint members. The sets at the nodes of a binary tree of height `𝔱 = 𝔠` form such a family. The
definition does not mention the height of the tree, and a tree constructed in one model of set
theory often remains a tower family in an extension in which `𝔱` is smaller.

For the compactum construction it suffices to have countably many cofinal lower bounds
for every decreasing sequence in the family.

Map the naturals to the Cantor cube indexed by the family, each `n` to the characteristic function
of the collection of its members containing `n`. The closure of the image is a separable,
sequentially compact, compact Hausdorff space with more than `𝔠` points. The proof follows that of
`TopologyByExample.exists_separable_seqCompact_compactum`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The countable lower-bound criterion was added by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

/-- The members of `𝒜` are infinite sets of naturals, any two almost nested or almost disjoint, and
every subfamily with a lower bound in `𝒜` for almost inclusion has a greatest lower bound in `𝒜`.
The members of `ℬ` are chains in `𝒜`, any two of which contain almost disjoint members. -/
structure IsTowerFamily (𝒜 : Set (Set ℕ)) (ℬ : Set (Set (Set ℕ))) : Prop where
  infinite : ∀ A ∈ 𝒜, A.Infinite
  nested : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ⊆* B ∨ B ⊆* A ∨ (A ∩ B).Finite
  bound : ∀ S ⊆ 𝒜, (∃ L ∈ 𝒜, ∀ A ∈ S, L ⊆* A) →
    ∃ G ∈ 𝒜, (∀ A ∈ S, G ⊆* A) ∧ ∀ L ∈ 𝒜, (∀ A ∈ S, L ⊆* A) → L ⊆* G
  subset : ∀ C ∈ ℬ, C ⊆ 𝒜
  chain : ∀ C ∈ ℬ, ∀ A ∈ C, ∀ B ∈ C, A ⊆* B ∨ B ⊆* A
  separated : ∀ C ∈ ℬ, ∀ D ∈ ℬ, C ≠ D → ∃ A ∈ C, ∃ B ∈ D, (A ∩ B).Finite

/-- There is a tower family with more than `𝔠` chains. -/
@[expose] def LargeTowerFamily : Prop :=
  ∃ (𝒜 : Set (Set ℕ)) (ℬ : Set (Set (Set ℕ))), IsTowerFamily 𝒜 ℬ ∧ 𝔠 < #ℬ

variable {𝒜 : Set (Set ℕ)} {ℬ : Set (Set (Set ℕ))}

/-- Every decreasing sequence in the family has a countable collection of lower bounds that
covers all its lower bounds for almost inclusion. The collection can be empty. -/
@[expose] def HasCountablyCofinalLowerBounds (𝒜 : Set (Set ℕ)) : Prop :=
  ∀ t : ℕ → 𝒜, (∀ ⦃m n⦄, m < n → (t n).val ⊆* (t m).val) →
    ∃ B : Set 𝒜, B.Countable ∧
      (∀ s ∈ B, ∀ n, s.val ⊆* (t n).val) ∧
      ∀ r : 𝒜, (∀ n, r.val ⊆* (t n).val) → ∃ s ∈ B, r.val ⊆* s.val

/-- A greatest lower bound gives a cofinal collection with at most one element. -/
theorem IsTowerFamily.hasCountablyCofinalLowerBounds (h : IsTowerFamily 𝒜 ℬ) :
    HasCountablyCofinalLowerBounds 𝒜 := by
  intro t _
  by_cases hr : ∃ r : 𝒜, ∀ n, r.val ⊆* (t n).val
  · obtain ⟨r, hr⟩ := hr
    obtain ⟨u, hu, hut, hmax⟩ := h.bound (range fun n ↦ (t n).val)
      (range_subset_iff.mpr fun n ↦ (t n).property)
      ⟨r.val, r.property, forall_mem_range.mpr hr⟩
    refine ⟨{⟨u, hu⟩}, countable_singleton _, ?_, ?_⟩
    · rintro s hs n
      rw [mem_singleton_iff.mp hs]
      exact hut _ ⟨n, rfl⟩
    · intro s hs
      exact ⟨⟨u, hu⟩, mem_singleton _, hmax _ s.property (forall_mem_range.mpr hs)⟩
  · exact ⟨∅, countable_empty, by simp, fun r hrt ↦ (hr ⟨r, hrt⟩).elim⟩

/-- Let the members of `𝒜` be almost nested or almost disjoint, with countably many cofinal lower
bounds for each decreasing sequence. If sets `E A` indexed by `𝒜` respect almost inclusion and
almost disjointness then some infinite set is not divided by any of them. -/
private theorem exists_undivided
    (hnested : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ⊆* B ∨ B ⊆* A ∨ (A ∩ B).Finite)
    (hbound : HasCountablyCofinalLowerBounds 𝒜) {E : 𝒜 → Set ℕ}
    (hmono : ∀ s r : 𝒜, r.val ⊆* s.val → E r ⊆* E s)
    (hdisj : ∀ s r : 𝒜, (s.val ∩ r.val).Finite → (E s ∩ E r).Finite) :
    ∃ D : Set ℕ, D.Infinite ∧ ∀ s, D ⊆* E s ∨ (D ∩ E s).Finite := by
  classical
  by_contra! hno
  obtain ⟨s₀, -⟩ := hno univ infinite_univ
  have hchoice (D : Set ℕ) : ∃ s, D.Infinite → (D \ E s).Infinite ∧ (D ∩ E s).Infinite := by
    by_cases hD : D.Infinite
    · obtain ⟨s, hs⟩ := hno D hD
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨s₀, fun h ↦ (hD h).elim⟩
  choose σ hσ using hchoice
  let D : ℕ → Set ℕ := fun n ↦ Nat.rec univ (fun _ D ↦ D ∩ E (σ D)) n
  let t (n : ℕ) := σ (D n)
  have hDinf (n : ℕ) : (D n).Infinite := by
    induction n with
    | zero => exact infinite_univ
    | succ n ih => exact (hσ _ ih).2
  have hanti : Antitone D := antitone_nat_of_succ_le fun n ↦ inter_subset_left
  have hsub {m n : ℕ} (h : m < n) : D n ⊆ E (t m) :=
    (hanti (Nat.succ_le_of_lt h)).trans inter_subset_right
  -- The chosen members form a strictly decreasing sequence.
  have hinc {m n : ℕ} (hmn : m < n) : (t n).val ⊆* (t m).val := by
    rcases hnested _ (t n).property _ (t m).property with hc | hc | hc
    · exact hc
    · exact ((hσ _ (hDinf n)).1 ((hmono _ _ hc).subset
        (sdiff_subset_sdiff_left (hsub hmn)))).elim
    · refine ((hσ _ (hDinf n)).2 ((hdisj _ _ hc).subset fun x hx ↦ ?_)).elim
      exact ⟨hx.2, hsub hmn hx.1⟩
  obtain ⟨B, hBc, hBlow, hBcof⟩ := hbound t (fun _ _ hmn ↦ hinc hmn)
  obtain ⟨F, hF, hFs⟩ : ∃ F : ℕ → Set ℕ, (∀ i n, F i ⊆* E (t n)) ∧
      ∀ r : 𝒜, (∀ n, r.val ⊆* (t n).val) → ∃ i, E r ⊆* F i := by
    by_cases hB : B.Nonempty
    · obtain ⟨f, hf⟩ := hBc.exists_eq_range hB
      refine ⟨E ∘ f, fun i n ↦ hmono _ _ (hBlow _ (hf ▸ mem_range_self i) n), ?_⟩
      intro r hr
      obtain ⟨s, hs, hrs⟩ := hBcof r hr
      obtain ⟨i, rfl⟩ := hf ▸ hs
      exact ⟨i, hmono _ _ hrs⟩
    · refine ⟨fun _ ↦ ∅, by simp [AlmostSubset], ?_⟩
      intro r hr
      obtain ⟨s, hs, _⟩ := hBcof r hr
      exact (hB ⟨s, hs⟩).elim
  -- The diagonal avoids the first n lower bounds at step n.
  have hpick (n : ℕ) : ∃ k ∈ D n, k ∉ E (t n) ∧ ∀ i ≤ n, k ∉ F i := by
    have hfin : (⋃ i ∈ Iic n, F i \ E (t n)).Finite :=
      (finite_Iic n).biUnion fun i _ ↦ hF i n
    obtain ⟨k, hk, hkf⟩ := ((hσ _ (hDinf n)).1.sdiff hfin).nonempty
    refine ⟨k, hk.1, hk.2, fun i hi hkF ↦ hkf ?_⟩
    exact mem_iUnion₂.mpr ⟨i, hi, hkF, hk.2⟩
  choose k hkD hkt hku using hpick
  have hkE {m n : ℕ} (h : m < n) : k n ∈ E (t m) := hsub h (hkD n)
  have hinj : Function.Injective k := by
    intro m n h
    rcases lt_trichotomy m n with hl | he | hl
    · exact (hkt m (h ▸ hkE hl)).elim
    · exact he
    · exact (hkt n (h ▸ hkE hl)).elim
  have hrange (n : ℕ) : range k ⊆* E (t n) := by
    refine ((finite_Iic n).image k).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact ⟨m, not_lt.mp fun hl ↦ hm (hkE hl), rfl⟩
  obtain ⟨r, hr, hr'⟩ := hno (range k) (infinite_range_of_injective hinj)
  have hbelow (n : ℕ) : r.val ⊆* (t n).val := by
    rcases hnested _ r.property _ (t n).property with hc | hc | hc
    · exact hc
    · exact (hr ((hrange n).trans (hmono _ _ hc))).elim
    · refine (hr' (((hrange n).union (hdisj _ _ hc)).subset fun x hx ↦ ?_)).elim
      by_cases hxt : x ∈ E (t n)
      · exact Or.inr ⟨hx.2, hxt⟩
      · exact Or.inl ⟨hx.1, hxt⟩
  obtain ⟨i, hi⟩ := hFs r hbelow
  refine hr' ((hi.union ((finite_Iio i).image k)).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  by_cases hni : n < i
  · exact Or.inr ⟨n, hni, rfl⟩
  · exact Or.inl ⟨hn, hku n i (Nat.le_of_not_gt hni)⟩

/-- A family of infinite sets that are almost nested or almost disjoint, with countably many
cofinal lower bounds for each decreasing sequence, gives a separable sequentially compact
compact Hausdorff space. It has at least as many points as there are pairwise separated chains. -/
theorem exists_towerFamily_compactum
    (hinfinite : ∀ A ∈ 𝒜, A.Infinite)
    (hnested : ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ⊆* B ∨ B ⊆* A ∨ (A ∩ B).Finite)
    (hbound : HasCountablyCofinalLowerBounds 𝒜)
    (hsubset : ∀ C ∈ ℬ, C ⊆ 𝒜)
    (hordered : ∀ C ∈ ℬ, ∀ A ∈ C, ∀ B ∈ C, A ⊆* B ∨ B ⊆* A)
    (hseparated : ∀ C ∈ ℬ, ∀ D ∈ ℬ, C ≠ D → ∃ A ∈ C, ∃ B ∈ D, (A ∩ B).Finite) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧
      SeqCompactSpace X ∧ #ℬ ≤ #X := by
  classical
  let e (n : ℕ) : 𝒜 → Bool := fun s ↦ decide (n ∈ s.val)
  let K : Set (𝒜 → Bool) := closure (range e)
  have hK : IsClosed K := isClosed_closure
  have hKc : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  -- An open set containing finitely many of the points `e n` contains no other point of `K`.
  have hfin {U : Set (𝒜 → Bool)} (hU : IsOpen U) (h : {n | e n ∈ U}.Finite) :
      (K ∩ U).Finite := by
    refine (h.image e).subset ?_
    rw [← (h.image e).isClosed.closure_eq, inter_comm]
    refine hU.inter_closure.trans (closure_mono ?_)
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, hx, rfl⟩
  have hopen (s : 𝒜) (b : Bool) : IsOpen {x : 𝒜 → Bool | x s = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply (A := fun _ : 𝒜 ↦ Bool) s)
  refine ⟨K, inferInstance, hKc, inferInstance, ?_, ?_, ?_⟩
  · refine ⟨range fun n ↦ ⟨e n, subset_closure ⟨n, rfl⟩⟩, countable_range _, fun y ↦ ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    exact y.property
  · rw [seqCompactSpace_iff]
    intro x _
    suffices h : ∃ y ∈ K, ∃ φ : ℕ → ℕ, StrictMono φ ∧
        Tendsto (fun n ↦ (x (φ n)).val) atTop (𝓝 y) by
      obtain ⟨y, hy, φ, hφ, ht⟩ := h
      exact ⟨⟨y, hy⟩, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr ht⟩
    by_cases hc : ∃ y, {n | x n = y}.Infinite
    · -- A constant subsequence.
      obtain ⟨y, hy⟩ := hc
      refine ⟨y, y.property, Nat.nth (· ∈ {n | x n = y}), Nat.nth_strictMono hy, ?_⟩
      refine tendsto_const_nhds.congr fun n ↦ ?_
      exact congrArg Subtype.val (Nat.nth_mem_of_infinite hy n).symm
    · push Not at hc
      have hpre {S : Set (𝒜 → Bool)} (hS : (K ∩ S).Finite) : {n | (x n).val ∈ S}.Finite := by
        refine (hS.biUnion fun y _ ↦ (show {n | (x n).val = y}.Finite from ?_)).subset
          fun n hn ↦ mem_iUnion₂.mpr ⟨(x n).val, ⟨(x n).property, hn⟩, rfl⟩
        by_cases hy : y ∈ K
        · exact (hc ⟨y, hy⟩).subset fun n hn ↦ Subtype.ext hn
        · exact finite_empty.subset fun n hn ↦ hy (hn ▸ (x n).property)
      let E (s : 𝒜) : Set ℕ := {n | (x n).val s = true}
      have hEmono (s r : 𝒜) (hsr : r.val ⊆* s.val) : E r ⊆* E s := by
        have hs : {n | e n ∈ {x | x r = true} ∩ {x | x s = false}}.Finite :=
          hsr.subset fun n hn ↦ ⟨of_decide_eq_true hn.1, of_decide_eq_false hn.2⟩
        exact (hpre (hfin ((hopen r true).inter (hopen s false)) hs)).subset fun n hn ↦
          ⟨hn.1, Bool.eq_false_of_not_eq_true hn.2⟩
      have hEdisj (s r : 𝒜) (hsr : (s.val ∩ r.val).Finite) : (E s ∩ E r).Finite := by
        have hs : {n | e n ∈ {x | x s = true} ∩ {x | x r = true}}.Finite :=
          hsr.subset fun n hn ↦ ⟨of_decide_eq_true hn.1, of_decide_eq_true hn.2⟩
        exact (hpre (hfin ((hopen s true).inter (hopen r true)) hs)).subset fun n hn ↦ hn
      obtain ⟨D, hD, hDE⟩ := exists_undivided hnested hbound hEmono hEdisj
      let φ := Nat.nth (· ∈ D)
      have hφ : StrictMono φ := Nat.nth_strictMono hD
      have hφD (n : ℕ) : φ n ∈ D := Nat.nth_mem_of_infinite hD n
      have hlim (s : 𝒜) : ∃ b, ∀ᶠ n in atTop, (x (φ n)).val s = b := by
        have hev {T : Set ℕ} (hT : T.Finite) : ∀ᶠ n in atTop, φ n ∉ T :=
          hφ.tendsto_atTop.eventually (Nat.cofinite_eq_atTop ▸ hT.compl_mem_cofinite)
        rcases hDE s with h | h
        · refine ⟨true, (hev h).mono fun n hn ↦ ?_⟩
          by_contra hne
          exact hn ⟨hφD n, hne⟩
        · refine ⟨false, (hev h).mono fun n hn ↦ ?_⟩
          by_contra hne
          exact hn ⟨hφD n, Bool.eq_true_of_ne_false hne⟩
      choose y hy using hlim
      have ht : Tendsto (fun n ↦ (x (φ n)).val) atTop (𝓝 y) := tendsto_pi_nhds.mpr fun s ↦
        tendsto_const_nhds.congr' ((hy s).mono fun _ h ↦ h.symm)
      exact ⟨y, hK.mem_of_tendsto ht (Eventually.of_forall fun n ↦ (x (φ n)).property), φ, hφ, ht⟩
  · -- Each chain gives a point.
    have hchain (C : ℬ) : ∃ y : K, ∀ (s : 𝒜) (b : Bool) (A : C.val),
        (∀ᶠ n in cofinite ⊓ 𝓟 A.val, e n s = b) → y.val s = b := by
      let G (A : C.val) : Filter ℕ := cofinite ⊓ 𝓟 A.val
      have hG (A : C.val) : (G A).NeBot := cofinite_inf_principal_neBot_iff.mpr
        (hinfinite _ (hsubset _ C.property A.property))
      have hle {A B : C.val} (hAB : A.val ⊆* B.val) : G A ≤ G B := by
        refine le_inf inf_le_left (le_principal_iff.mpr ?_)
        have h1 : (A.val \ B.val)ᶜ ∈ G A := mem_inf_of_left hAB.compl_mem_cofinite
        have h2 : A.val ∈ G A := mem_inf_of_right (mem_principal_self _)
        filter_upwards [h1, h2] with n hn hn'
        by_contra h
        exact hn ⟨hn', h⟩
      have hdir : Directed (· ≥ ·) G := fun A B ↦ by
        rcases hordered _ C.property _ A.property _ B.property with hAB | hBA
        · exact ⟨A, le_rfl, hle hAB⟩
        · exact ⟨B, hle hBA, le_rfl⟩
      have : (⨅ A, G A).NeBot := iInf_neBot_of_directed hdir hG
      let W := Ultrafilter.of (⨅ A, G A)
      let e' (n : ℕ) : K := ⟨e n, subset_closure ⟨n, rfl⟩⟩
      obtain ⟨y, hy⟩ : ∃ y, Tendsto e' W (𝓝 y) := ⟨_, (W.map e').le_nhds_lim⟩
      refine ⟨y, fun s b A h ↦ ?_⟩
      have h1 : {n | e n s = b} ∈ (W : Filter ℕ) :=
        (Ultrafilter.of_le _) (mem_iInf_of_mem A h)
      have h2 : Tendsto (fun n ↦ e n s) W (𝓝 (y.val s)) :=
        ((continuous_apply s).comp continuous_subtypeVal).continuousAt.tendsto.comp hy
      exact tendsto_nhds_unique h2 (tendsto_const_nhds.congr' (mem_of_superset h1 fun n hn ↦
        hn.symm))
    choose y hy using hchain
    refine mk_le_of_injective (f := y) fun C D hCD ↦ ?_
    by_contra hne
    obtain ⟨A, hA, B, hB, hAB⟩ :=
      hseparated _ C.property _ D.property (Subtype.coe_ne_coe.mpr hne)
    have hA' := hsubset _ C.property hA
    have h1 := hy C ⟨A, hA'⟩ true ⟨A, hA⟩
      (mem_inf_of_right (mem_principal.mpr fun n hn ↦ decide_eq_true hn))
    have h2 := hy D ⟨A, hA'⟩ false ⟨B, hB⟩ <| by
      have h1 : (A ∩ B)ᶜ ∈ cofinite ⊓ 𝓟 B := mem_inf_of_left hAB.compl_mem_cofinite
      have h2 : B ∈ cofinite ⊓ 𝓟 B := mem_inf_of_right (mem_principal_self _)
      filter_upwards [h1, h2] with n hn hn'
      exact decide_eq_false fun hnA ↦ hn ⟨hnA, hn'⟩
    rw [hCD, h2] at h1
    exact Bool.false_ne_true h1

/-- **A tower family gives a separable, sequentially compact, compact Hausdorff space with at least
as many points as there are chains.** -/
theorem IsTowerFamily.exists_compactum (h : IsTowerFamily 𝒜 ℬ) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧
      SeqCompactSpace X ∧ #ℬ ≤ #X :=
  exists_towerFamily_compactum h.infinite h.nested h.hasCountablyCofinalLowerBounds
    h.subset h.chain h.separated

/-- If there is a tower family with more than `𝔠` chains, then some separable, sequentially compact,
compact Hausdorff space has more than `𝔠` points. -/
theorem LargeTowerFamily.not_separableSeqCompactCardinality (h : LargeTowerFamily) :
    ¬SeparableSeqCompactCardinality := by
  obtain ⟨𝒜, ℬ, h, hc⟩ := h
  obtain ⟨X, _, _, _, _, _, hX⟩ := h.exists_compactum
  exact fun hV ↦ (hc.trans_le hX).not_ge (hV X)

end TopologyByExample
