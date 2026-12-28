/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitRecursion

/-!
# The compact space of a splitting

A *splitting* consists of a Luzin sequence for pairs `x β`, `β < ω₁`, in the Cantor set `Q` and of
sets `C β` as constructed in the previous file. The Cantor set with the points `x β` doubled then
has a compact Hausdorff topology in which the sets `C β` are open and closed, and the points of the
fibres are separated only by these sets. We prove:

* every nonempty open set contains the preimage of a nonempty open subset of `Q`;
* the space is hereditarily Lindelöf;
* the square is hereditarily Lindelöf up to pairs of different points in one fibre;
* the space is not second countable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set PiNat Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SplitCantor

/-- The data of the construction. -/
structure Splitting where
  /-- The points which are split. -/
  x : OmegaOne → Q
  inj : Function.Injective x
  luzin : ∀ G : Set (Q × Q), IsOpen G → Dense G →
    ∃ ξ, ∀ β γ, ξ ≤ β → ξ ≤ γ → β ≠ γ → (x β, x γ) ∈ G
  /-- The sets splitting the points. -/
  C : OmegaOne → Set (DPt x)
  splits : ∀ β, Splits C (Iio β) β (C β)
  dense : ∀ β i k, ∃ q : DPt x, (∀ γ, base q ≠ x γ) ∧ base q ∈ cylinder (x β) k ∧
    (q ∈ C β ↔ i = true)
  acc : ∀ F : ℕ → DPt x × DPt x, ∃ ξ, ∀ β, ξ ≤ β → Valid β F → Accumulates β (C β) F

variable (S : Splitting)

/-- The space of a splitting. -/
def Splitting.Space : Type := DPt S.x

namespace Splitting

variable {S}

/-- The projection. -/
def pr (p : S.Space) : Q := base (x := S.x) p

variable (S) in
/-- The two points over `x β`. -/
def pt (β : OmegaOne) (i : Bool) : S.Space := fib S.x β i

/-- The basic neighbourhoods. -/
def ball (p : S.Space) (k : ℕ) : Set S.Space :=
  {q | q ∈ side S.C univ p ∧ base q ∈ cylinder (base p) k}

variable (S) in
/-- The splitting sets as subsets of the space. -/
def CC (β : OmegaOne) : Set S.Space := S.C β

theorem pr_pt (β : OmegaOne) (i : Bool) : pr (pt S β i) = S.x β := rfl

theorem pt_mem_iff (β : OmegaOne) (i : Bool) : pt S β i ∈ CC S β ↔ i = true :=
  (S.splits β).mem_iff rfl

theorem eq_pt {p : S.Space} {β : OmegaOne} (h : pr p = S.x β) : ∃ i, p = pt S β i :=
  ⟨sgn p, eq_fib h⟩

theorem mem_ball_pt {β : OmegaOne} {i : Bool} {q : S.Space} {k : ℕ} :
    q ∈ ball (pt S β i) k ↔ (q ∈ CC S β ↔ i = true) ∧ pr q ∈ cylinder (S.x β) k := by
  refine and_congr_left fun _ ↦ ⟨fun h ↦ h β trivial rfl, fun h γ _ hγ ↦ ?_⟩
  obtain rfl : β = γ := S.inj hγ
  exact h

theorem mem_ball_of_ne {p q : S.Space} {k : ℕ} (hp : ∀ γ, pr p ≠ S.x γ) :
    q ∈ ball p k ↔ pr q ∈ cylinder (pr p) k :=
  ⟨fun h ↦ h.2, fun h ↦ ⟨fun γ _ hγ ↦ (hp γ hγ).elim, h⟩⟩

theorem self_mem_ball (p : S.Space) (k : ℕ) : p ∈ ball p k :=
  ⟨fun β _ hβ ↦ (S.splits β).mem_iff hβ, self_mem_cylinder _ _⟩

theorem ball_anti (p : S.Space) : Antitone (ball p) :=
  fun _ _ h _ hq ↦ ⟨hq.1, cylinder_anti _ h hq.2⟩

theorem cylinder_subset {y z : Q} {k : ℕ} (h : z ∈ cylinder y k) :
    cylinder z k ⊆ cylinder y k := by
  rw [(mem_cylinder_iff_eq (E := fun _ ↦ Bool)).1 h]

/-- The sets `C β` are trivial near all points. -/
theorem exists_ball_C (β : OmegaOne) (p : S.Space) :
    ∃ k, ∀ q ∈ ball p k, (q ∈ CC S β ↔ p ∈ CC S β) := by
  obtain ⟨k, hk⟩ := (S.splits β).triv (subset_univ _) (mem_univ β) p
  exact ⟨k, fun q hq ↦ hk q hq.1 hq.2⟩

theorem exists_ball_subset {p q : S.Space} {k : ℕ} (hq : q ∈ ball p k) :
    ∃ m, ball q m ⊆ ball p k := by
  by_cases hp : ∃ γ, pr p = S.x γ
  · obtain ⟨γ, hγ⟩ := hp
    obtain ⟨i, rfl⟩ := eq_pt hγ
    obtain ⟨m, hm⟩ := exists_ball_C γ q
    refine ⟨max m k, fun t ht ↦ ?_⟩
    rw [mem_ball_pt] at hq ⊢
    exact ⟨(hm t (ball_anti q (le_max_left m k) ht)).trans hq.1,
      cylinder_subset hq.2 (cylinder_anti _ (le_max_right m k) ht.2)⟩
  · push Not at hp
    refine ⟨k, fun t ht ↦ (mem_ball_of_ne hp).2 ?_⟩
    exact cylinder_subset ((mem_ball_of_ne hp).1 hq) ht.2

instance : TopologicalSpace S.Space where
  IsOpen U := ∀ p ∈ U, ∃ k, ball p k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter := fun U V hU hV p hp ↦ by
    obtain ⟨m, hm⟩ := hU p hp.1
    obtain ⟨n, hn⟩ := hV p hp.2
    exact ⟨max m n, subset_inter ((ball_anti p (le_max_left m n)).trans hm)
      ((ball_anti p (le_max_right m n)).trans hn)⟩
  isOpen_sUnion := fun T hT p ⟨U, hU, hp⟩ ↦ by
    obtain ⟨m, hm⟩ := hT U hU p hp
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_ball (p : S.Space) (k : ℕ) : IsOpen (ball p k) := fun _ hq ↦ exists_ball_subset hq

theorem hasBasis (p : S.Space) : (𝓝 p).HasBasis (fun _ ↦ True) (ball p) := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨m, _, hm⟩ ↦
    mem_of_superset ((isOpen_ball p m).mem_nhds (self_mem_ball p m)) hm⟩⟩
  obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.1 hU
  obtain ⟨m, hm⟩ := hV p hp
  exact ⟨m, trivial, hm.trans hVU⟩

theorem continuous_pr : Continuous (pr : S.Space → Q) := by
  refine ⟨fun U hU p hp ↦ ?_⟩
  obtain ⟨_, ⟨z, k, rfl⟩, hz, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ ↦ Bool)).exists_subset_of_mem_open hp hU
  exact ⟨k, fun q hq ↦ hsub (cylinder_subset hz hq.2)⟩

theorem isOpen_C (β : OmegaOne) : IsOpen (CC S β) := fun p hp ↦ by
  obtain ⟨k, hk⟩ := exists_ball_C β p
  exact ⟨k, fun q hq ↦ (hk q hq).2 hp⟩

theorem isOpen_compl_C (β : OmegaOne) : IsOpen ((CC S β)ᶜ) := fun p hp ↦ by
  obtain ⟨k, hk⟩ := exists_ball_C β p
  exact ⟨k, fun q hq h ↦ hp ((hk q hq).1 h)⟩

theorem surjective_pr : Function.Surjective (pr : S.Space → Q) :=
  fun y ↦ ⟨(⟨(y, false), fun h ↦ by cases h⟩ : DPt S.x), rfl⟩

theorem exists_eq_pt_of_ne {p q : S.Space} (hne : p ≠ q) (h : pr p = pr q) :
    ∃ β i, p = pt S β i ∧ q = pt S β (!i) := by
  have hs : sgn p ≠ sgn q := fun hs ↦ hne (ext_base_sgn h hs)
  obtain ⟨β, hβ⟩ : ∃ β, pr p = S.x β := by
    cases hp : sgn p
    · have hq : sgn q = true := by
        cases hq : sgn q
        · exact (hs (hp.trans hq.symm)).elim
        · rfl
      obtain ⟨β, hβ⟩ := q.property hq
      exact ⟨β, h.trans hβ.symm⟩
    · obtain ⟨β, hβ⟩ := p.property hp
      exact ⟨β, hβ.symm⟩
  refine ⟨β, sgn p, eq_fib hβ, (eq_fib (h.symm.trans hβ)).trans ?_⟩
  have : sgn q = !sgn p := by
    cases hp : sgn p <;> cases hq : sgn q <;> simp_all
  rw [this]
  rfl

instance : T2Space S.Space := by
  refine ⟨fun p q hne ↦ ?_⟩
  by_cases h : pr p = pr q
  · obtain ⟨β, i, rfl, rfl⟩ := exists_eq_pt_of_ne hne h
    cases i
    · exact ⟨_, _, isOpen_compl_C β, isOpen_C β, fun h ↦ by simpa using (pt_mem_iff β false).1 h,
        (pt_mem_iff β true).2 rfl, disjoint_compl_left⟩
    · exact ⟨_, _, isOpen_C β, isOpen_compl_C β, (pt_mem_iff β true).2 rfl,
        fun h ↦ by simpa using (pt_mem_iff β false).1 h, disjoint_compl_right⟩
  · obtain ⟨U, V, hU, hV, hp, hq, hd⟩ := t2_separation h
    exact ⟨_, _, hU.preimage continuous_pr, hV.preimage continuous_pr, hp, hq, hd.preimage _⟩

instance : CompactSpace S.Space := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun f _ ↦ ?_⟩
  obtain ⟨y, -, hy⟩ := isCompact_iff_ultrafilter_le_nhds.1 (isCompact_univ (X := Q))
    (f.map pr) (by simp)
  have hcyl (k : ℕ) : {q : S.Space | pr q ∈ cylinder y k} ∈ f :=
    hy ((isOpen_cylinder (fun _ : ℕ ↦ Bool) y k).mem_nhds (self_mem_cylinder y k))
  by_cases hyx : ∃ β, y = S.x β
  · obtain ⟨β, rfl⟩ := hyx
    have key (i : Bool) (hi : {q : S.Space | q ∈ CC S β ↔ i = true} ∈ f) :
        ∃ p ∈ univ, (f : Filter S.Space) ≤ 𝓝 p :=
      ⟨pt S β i, trivial, (hasBasis _).ge_iff.2 fun k _ ↦
        mem_of_superset (inter_mem hi (hcyl k)) fun q hq ↦ mem_ball_pt.2 hq⟩
    rcases Ultrafilter.mem_or_compl_mem f (CC S β) with h | h
    · exact key true (mem_of_superset h fun q hq ↦ ⟨fun _ ↦ rfl, fun _ ↦ hq⟩)
    · exact key false (mem_of_superset h fun q hq ↦ ⟨fun h ↦ (hq h).elim, fun h ↦ by cases h⟩)
  · push Not at hyx
    obtain ⟨p, rfl⟩ := surjective_pr (S := S) y
    exact ⟨p, trivial, (hasBasis p).ge_iff.2 fun k _ ↦
      mem_of_superset (hcyl k) fun q hq ↦ (mem_ball_of_ne hyx).2 hq⟩

/-- **Irreducibility.** Every nonempty open set contains the preimage of a nonempty open set. -/
theorem exists_preimage_subset {U : Set S.Space} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ W : Set Q, IsOpen W ∧ W.Nonempty ∧ pr ⁻¹' W ⊆ U := by
  have key {p : S.Space} (hp : p ∈ U) (hpx : ∀ γ, pr p ≠ S.x γ) :
      ∃ W : Set Q, IsOpen W ∧ W.Nonempty ∧ pr ⁻¹' W ⊆ U := by
    obtain ⟨k, hk⟩ := hU p hp
    exact ⟨cylinder (pr p) k, isOpen_cylinder (fun _ : ℕ ↦ Bool) _ _, ⟨_, self_mem_cylinder _ _⟩,
      fun q hq ↦ hk ((mem_ball_of_ne hpx).2 hq)⟩
  obtain ⟨p, hp⟩ := hne
  by_cases hpx : ∃ γ, pr p = S.x γ
  · obtain ⟨γ, hγ⟩ := hpx
    obtain ⟨i, rfl⟩ := eq_pt hγ
    obtain ⟨k, hk⟩ := hU _ hp
    obtain ⟨q, hq, hqk, hqC⟩ := S.dense γ i k
    exact key (p := q) (hk (mem_ball_pt.2 ⟨hqC, hqk⟩)) hq
  · push Not at hpx
    exact key hp hpx

/-- A dense open subset of the Cantor set contains a tail of the sequence. -/
theorem exists_tail {G : Set Q} (hG : IsOpen G) (hd : Dense G) : ∃ ξ, ∀ β, ξ ≤ β → S.x β ∈ G := by
  obtain ⟨ξ, hξ⟩ := S.luzin (Prod.fst ⁻¹' G) (hG.preimage continuous_fst)
    (hd.preimage isOpenMap_fst)
  exact ⟨ξ, fun β hβ ↦ hξ β (Order.succ β) hβ (hβ.trans (Order.le_succ β))
    (Order.lt_succ β).ne⟩

/-- The union of an open set and its exterior is dense. -/
theorem dense_union_exterior {Y : Type} [TopologicalSpace Y] (G : Set Y) :
    Dense (G ∪ (closure G)ᶜ) := by
  intro y
  by_cases hy : y ∈ closure G
  · exact closure_mono subset_union_left hy
  · exact subset_closure (Or.inr hy)

/-- Every family of open sets has a countable subfamily with the same union. -/
theorem exists_countable {ι : Type} (U : ι → Set S.Space) (hU : ∀ i, IsOpen (U i)) :
    ∃ t : Set ι, t.Countable ∧ ∀ i, U i ⊆ ⋃ j ∈ t, U j := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨∅, countable_empty, fun i ↦ hι.elim i⟩
  let 𝒲 : Set (Set Q) := {B ∈ countableBasis Q | ∃ i, pr ⁻¹' B ⊆ U i}
  have h𝒲 : 𝒲.Countable := (countable_countableBasis Q).mono (sep_subset _ _)
  choose! f hf using fun B (hB : B ∈ 𝒲) ↦ hB.2
  let G : Set Q := ⋃₀ 𝒲
  have hG : IsOpen G := isOpen_sUnion fun B hB ↦ isOpen_of_mem_countableBasis hB.1
  obtain ⟨ξ, hξ⟩ := S.exists_tail (hG.union isClosed_closure.isOpen_compl) (dense_union_exterior G)
  have hcl {i : ι} {p : S.Space} (hp : p ∈ U i) : pr p ∈ closure G := by
    refine mem_closure_iff.2 fun O hO hpO ↦ ?_
    obtain ⟨W, hW, ⟨w, hw⟩, hWU⟩ := exists_preimage_subset
      ((hU i).inter (hO.preimage continuous_pr)) ⟨p, hp, hpO⟩
    obtain ⟨B, hB, hwB, hBW⟩ := (isBasis_countableBasis Q).exists_subset_of_mem_open hw hW
    obtain ⟨q, rfl⟩ := surjective_pr (S := S) w
    exact ⟨pr q, (hWU hw).2, B, ⟨hB, i, fun t ht ↦ (hWU (hBW ht)).1⟩, hwB⟩
  let R : Set S.Space := (fun a : OmegaOne × Bool ↦ pt S a.1 a.2) '' (Iio ξ ×ˢ univ)
  have hR : R.Countable := (((OmegaOne.countable_Iic ξ).mono Iio_subset_Iic_self).prod
    countable_univ).image _
  let t₀ : Set S.Space := R ∩ ⋃ i, U i
  have hex (p : S.Space) (hp : p ∈ t₀) : ∃ i, p ∈ U i := mem_iUnion.1 hp.2
  choose! g hg using hex
  refine ⟨f '' 𝒲 ∪ g '' t₀, (h𝒲.image f).union ((hR.mono inter_subset_left).image g),
    fun i p hp ↦ ?_⟩
  by_cases hpG : pr p ∈ G
  · obtain ⟨B, hB, hpB⟩ := hpG
    exact mem_iUnion₂.2 ⟨f B, Or.inl ⟨B, hB, rfl⟩, hf B hB hpB⟩
  · have hpx : ∃ γ, pr p = S.x γ := by
      by_contra! hpx
      obtain ⟨k, hk⟩ := hU i p hp
      obtain ⟨B, hB, hpB, hBW⟩ := (isBasis_countableBasis Q).exists_subset_of_mem_open
        (self_mem_cylinder (pr p) k) (isOpen_cylinder (fun _ : ℕ ↦ Bool) _ _)
      exact hpG ⟨B, ⟨hB, i, fun q hq ↦ hk ((mem_ball_of_ne hpx).2 (hBW hq))⟩, hpB⟩
    obtain ⟨γ, hγ⟩ := hpx
    have hγξ : γ < ξ := by
      by_contra! hle
      rcases hξ γ hle with h | h
      · exact hpG (hγ ▸ h)
      · exact h (hγ ▸ hcl hp)
    obtain ⟨j, rfl⟩ := eq_pt hγ
    have hpt : pt S γ j ∈ t₀ := ⟨⟨(γ, j), ⟨hγξ, trivial⟩, rfl⟩, mem_iUnion.2 ⟨i, hp⟩⟩
    exact mem_iUnion₂.2 ⟨g _, Or.inr ⟨_, hpt, rfl⟩, hg _ hpt⟩

/-- Every family of open subsets of the square has a countable subfamily with the same union, up
to pairs of different points in one fibre. -/
theorem exists_countable_square {ι : Type} (U : ι → Set (S.Space × S.Space))
    (hU : ∀ i, IsOpen (U i)) : ∃ t : Set ι, t.Countable ∧
      ∀ i, ∀ p ∈ U i, (p.1 ≠ p.2 ∧ pr p.1 = pr p.2) ∨ p ∈ ⋃ j ∈ t, U j := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨∅, countable_empty, fun i ↦ hι.elim i⟩
  let sq (B : Set Q × Set Q) : Set (S.Space × S.Space) := (pr ⁻¹' B.1) ×ˢ (pr ⁻¹' B.2)
  let 𝒲 : Set (Set Q × Set Q) := {B ∈ countableBasis Q ×ˢ countableBasis Q | ∃ i, sq B ⊆ U i}
  have h𝒲 : 𝒲.Countable := ((countable_countableBasis Q).prod (countable_countableBasis Q)).mono
    (sep_subset _ _)
  choose! f hf using fun B (hB : B ∈ 𝒲) ↦ hB.2
  let G : Set (Q × Q) := ⋃ B ∈ 𝒲, B.1 ×ˢ B.2
  have hG : IsOpen G := isOpen_biUnion fun B hB ↦
    (isOpen_of_mem_countableBasis hB.1.1).prod (isOpen_of_mem_countableBasis hB.1.2)
  obtain ⟨ξ, hξ⟩ := S.luzin _ (hG.union isClosed_closure.isOpen_compl) (dense_union_exterior G)
  -- the points in the exceptional set
  have hcl {i : ι} {p : S.Space × S.Space} (hp : p ∈ U i) : (pr p.1, pr p.2) ∈ closure G := by
    refine mem_closure_iff.2 fun O hO hpO ↦ ?_
    have hV : IsOpen (U i ∩ Prod.map pr pr ⁻¹' O) :=
      (hU i).inter (hO.preimage (continuous_pr.prodMap continuous_pr))
    obtain ⟨A, A', hA, hA', hpA, hpA', hAU⟩ := isOpen_prod_iff.1 hV p.1 p.2 ⟨hp, hpO⟩
    obtain ⟨W, hW, ⟨w, hw⟩, hWA⟩ := exists_preimage_subset hA ⟨_, hpA⟩
    obtain ⟨W', hW', ⟨w', hw'⟩, hWA'⟩ := exists_preimage_subset hA' ⟨_, hpA'⟩
    obtain ⟨B, hB, hwB, hBW⟩ := (isBasis_countableBasis Q).exists_subset_of_mem_open hw hW
    obtain ⟨B', hB', hwB', hBW'⟩ := (isBasis_countableBasis Q).exists_subset_of_mem_open hw' hW'
    obtain ⟨q, rfl⟩ := surjective_pr (S := S) w
    obtain ⟨q', rfl⟩ := surjective_pr (S := S) w'
    have hsub : sq (B, B') ⊆ U i := fun t ht ↦ (hAU ⟨hWA (hBW ht.1), hWA' (hBW' ht.2)⟩).1
    exact ⟨(pr q, pr q'), (hAU (a := (q, q')) ⟨hWA hw, hWA' hw'⟩).2,
      mem_iUnion₂.2 ⟨(B, B'), ⟨⟨hB, hB'⟩, i, hsub⟩, hwB, hwB'⟩⟩
  -- the countable subfamilies
  obtain ⟨t₂, ht₂, hd⟩ := exists_countable (fun i ↦ {p : S.Space | (p, p) ∈ U i})
    fun i ↦ (hU i).preimage (continuous_id.prodMk continuous_id)
  choose t₃ ht₃ hs₃ using fun a : S.Space ↦ exists_countable (fun i ↦ {p : S.Space | (a, p) ∈ U i})
    fun i ↦ (hU i).preimage (Continuous.prodMk_right a)
  choose t₄ ht₄ hs₄ using fun a : S.Space ↦ exists_countable (fun i ↦ {p : S.Space | (p, a) ∈ U i})
    fun i ↦ (hU i).preimage (Continuous.prodMk_left a)
  choose t₅ ht₅ hs₅ using fun B : Set Q ↦ exists_countable
    (fun i ↦ {p : S.Space | ∃ O, IsOpen O ∧ p ∈ O ∧ (pr ⁻¹' B) ×ˢ O ⊆ U i})
    fun i ↦ isOpen_iff_forall_mem_open.2 fun p ⟨O, hO, hp, h⟩ ↦
      ⟨O, fun q hq ↦ ⟨O, hO, hq, h⟩, hO, hp⟩
  choose t₆ ht₆ hs₆ using fun B : Set Q ↦ exists_countable
    (fun i ↦ {p : S.Space | ∃ O, IsOpen O ∧ p ∈ O ∧ O ×ˢ (pr ⁻¹' B) ⊆ U i})
    fun i ↦ isOpen_iff_forall_mem_open.2 fun p ⟨O, hO, hp, h⟩ ↦
      ⟨O, fun q hq ↦ ⟨O, hO, hq, h⟩, hO, hp⟩
  let R : Set S.Space := (fun a : OmegaOne × Bool ↦ pt S a.1 a.2) '' (Iio ξ ×ˢ univ)
  have hR : R.Countable := (((OmegaOne.countable_Iic ξ).mono Iio_subset_Iic_self).prod
    countable_univ).image _
  refine ⟨f '' 𝒲 ∪ t₂ ∪ (⋃ a ∈ R, t₃ a) ∪ (⋃ a ∈ R, t₄ a) ∪ (⋃ B ∈ countableBasis Q, t₅ B) ∪
    ⋃ B ∈ countableBasis Q, t₆ B, ?_, ?_⟩
  · exact (((((h𝒲.image f).union ht₂).union (hR.biUnion fun a _ ↦ ht₃ a)).union
      (hR.biUnion fun a _ ↦ ht₄ a)).union
      ((countable_countableBasis Q).biUnion fun B _ ↦ ht₅ B)).union
      ((countable_countableBasis Q).biUnion fun B _ ↦ ht₆ B)
  rintro i ⟨a, b⟩ hp
  -- a point outside the fibres in one of the coordinates
  have hbas {a : S.Space} (ha : ∀ γ, pr a ≠ S.x γ) {A : Set S.Space} (hA : IsOpen A) (haA : a ∈ A) :
      ∃ B ∈ countableBasis Q, pr a ∈ B ∧ pr ⁻¹' B ⊆ A := by
    obtain ⟨k, hk⟩ := hA a haA
    obtain ⟨B, hB, haB, hBW⟩ := (isBasis_countableBasis Q).exists_subset_of_mem_open
      (self_mem_cylinder (pr a) k) (isOpen_cylinder (fun _ : ℕ ↦ Bool) _ _)
    exact ⟨B, hB, haB, fun q hq ↦ hk ((mem_ball_of_ne ha).2 (hBW hq))⟩
  obtain ⟨A, A', hA, hA', haA, hbA', hAU⟩ := isOpen_prod_iff.1 (hU i) a b hp
  by_cases ha : ∃ β, pr a = S.x β
  swap
  · push Not at ha
    obtain ⟨B, hB, haB, hBA⟩ := hbas ha hA haA
    obtain ⟨j, hj, O, -, hbO, hO⟩ := mem_iUnion₂.1 (hs₅ B i
      ⟨A', hA', hbA', (prod_mono hBA Subset.rfl).trans hAU⟩)
    exact Or.inr (mem_iUnion₂.2 ⟨j, Or.inl (Or.inr (mem_iUnion₂.2 ⟨B, hB, hj⟩)), hO ⟨haB, hbO⟩⟩)
  by_cases hb : ∃ β, pr b = S.x β
  swap
  · push Not at hb
    obtain ⟨B, hB, hbB, hBA⟩ := hbas hb hA' hbA'
    obtain ⟨j, hj, O, -, haO, hO⟩ := mem_iUnion₂.1 (hs₆ B i
      ⟨A, hA, haA, (prod_mono Subset.rfl hBA).trans hAU⟩)
    exact Or.inr (mem_iUnion₂.2 ⟨j, Or.inr (mem_iUnion₂.2 ⟨B, hB, hj⟩), hO ⟨haO, hbB⟩⟩)
  obtain ⟨β, hβ⟩ := ha
  obtain ⟨γ, hγ⟩ := hb
  by_cases hβγ : β = γ
  · by_cases hab : a = b
    · subst hab
      obtain ⟨j, hj, h⟩ := mem_iUnion₂.1 (hd i hp)
      exact Or.inr (mem_iUnion₂.2 ⟨j, Or.inl (Or.inl (Or.inl (Or.inl (Or.inr hj)))), h⟩)
    · exact Or.inl ⟨hab, by rw [hβ, hγ, hβγ]⟩
  right
  by_cases hGp : (pr a, pr b) ∈ G
  · obtain ⟨B, hB, h⟩ := mem_iUnion₂.1 hGp
    exact mem_iUnion₂.2 ⟨f B, Or.inl (Or.inl (Or.inl (Or.inl (Or.inl ⟨B, hB, rfl⟩)))), hf B hB h⟩
  have hlt : β < ξ ∨ γ < ξ := by
    by_contra! hle
    rcases hξ β γ hle.1 hle.2 hβγ with h | h
    · exact hGp (by rw [hβ, hγ]; exact h)
    · refine h ?_
      rw [← hβ, ← hγ]
      exact hcl hp
  rcases hlt with hlt | hlt
  · obtain ⟨s, rfl⟩ := eq_pt hβ
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.1 (hs₃ (pt S β s) i hp)
    exact mem_iUnion₂.2 ⟨j, Or.inl (Or.inl (Or.inl (Or.inr
      (mem_iUnion₂.2 ⟨_, ⟨(β, s), ⟨hlt, trivial⟩, rfl⟩, hj⟩)))), h⟩
  · obtain ⟨s, rfl⟩ := eq_pt hγ
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.1 (hs₄ (pt S γ s) i hp)
    exact mem_iUnion₂.2 ⟨j, Or.inl (Or.inl (Or.inr
      (mem_iUnion₂.2 ⟨_, ⟨(γ, s), ⟨hlt, trivial⟩, rfl⟩, hj⟩))), h⟩

/-- The space is not second countable. -/
theorem not_secondCountable : ¬SecondCountableTopology S.Space := by
  intro h
  let P : Set (S.Space × S.Space) := range fun β ↦ (pt S β true, pt S β false)
  have hopen (β : OmegaOne) : IsOpen ((CC S β) ×ˢ (CC S β)ᶜ) :=
    (isOpen_C β).prod (isOpen_compl_C β)
  obtain ⟨t, ht, htP⟩ := (HereditarilyLindelofSpace.isLindelof P).elim_countable_subcover
    (fun β ↦ (CC S β) ×ˢ (CC S β)ᶜ) hopen (by
      rintro _ ⟨β, rfl⟩
      exact mem_iUnion.2 ⟨β, (pt_mem_iff β true).2 rfl,
        fun h ↦ by simpa using (pt_mem_iff β false).1 h⟩)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨β, hβ, h₁, h₂⟩ := mem_iUnion₂.1 (htP ⟨Order.succ b, rfl⟩)
  have hlt : β < Order.succ b := Order.lt_succ_of_le (hb hβ)
  obtain ⟨k, hk⟩ := (S.splits β).1 (fib S.x (Order.succ b) true)
    fun h ↦ hlt.ne' (S.inj h)
  refine h₂ ((hk (fib S.x (Order.succ b) false) (fun γ (hγ : γ < β) h ↦ ?_)
    (self_mem_cylinder _ _)).2 h₁)
  exact ((hγ.trans hlt).ne' (S.inj h)).elim

end Splitting

end TopologyByExample.OpenProblems.Resolved.SplitCantor
