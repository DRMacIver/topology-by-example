/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Rank
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.ThickenedIndicator

/-!
# A separable Rosenthal compactum with Borel traces which is not a Cantor compactum

This disproves the Marciszewski–Pol conjecture as stated in the catalogue (TBE-OP-0393): there are a
separable Rosenthal compactum `K` and a countable dense `D ⊆ K` such that `C_D(K)` is Borel in `ℝ^D`
while `K` does not embed into the Baire class one functions on the Cantor set.

The points of `D` are indexed by a finite initial part of a code `b` of a tree and a threshold.
Above `b` the compactum is a split linearly ordered set over the codes of the branches of the tree.
The two extreme points above `b` differ exactly when the tree has a branch, so an embedding would
make the set of ill-founded trees a projection of a Borel set with `Fσ` sections in the Cantor set,
hence Borel. On the other hand, membership in `C_D(K)` only involves the cuts at the countably many
codes which do not represent a branch, so it is a Borel condition which never asks whether a tree
has a branch.

The projection theorem is the case of the Arsenin–Kunugui theorem for `Fσ` sections in a compact
factor. It is proved here from the Lusin and Novikov separation theorems, a derivative on the trees
of witnesses, and the Kunen–Martin bound for the ranks of analytic well-founded relations.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace MeasureTheory
open scoped Ordinal
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0393

/-! ### Analytic sets -/

private instance {α : Type*} [TopologicalSpace α] [SecondCountableTopology α]
    [IsCompletelyMetrizableSpace α] : PolishSpace α := ⟨⟩

private theorem isOpen_coord {ι : Type*} (j : ι) (b : Bool) : IsOpen {y : ι → Bool | y j = b} :=
  (isOpen_discrete {b}).preimage (continuous_apply (A := fun _ : ι => Bool) j)

private theorem exists_nat_range {Y : Type*} [TopologicalSpace Y] {s : Set Y} (hs : AnalyticSet s)
    (hne : s.Nonempty) : ∃ f : (ℕ → ℕ) → Y, Continuous f ∧ range f = s := by
  obtain ⟨β, _, _, f, hf, hr⟩ := analyticSet_iff_exists_polishSpace_range.1 hs
  have : Nonempty β := by
    obtain ⟨y, hy⟩ := hne
    rw [← hr] at hy
    obtain ⟨b, -⟩ := hy
    exact ⟨b⟩
  obtain ⟨g, hg, hgs⟩ := PolishSpace.exists_nat_nat_continuous_surjective β
  exact ⟨f ∘ g, hf.comp hg, by rw [hgs.range_comp, hr]⟩

private theorem analytic_iInter {Z ι : Type*} [TopologicalSpace Z] [PolishSpace Z] [Countable ι]
    {s : ι → Set Z} (hs : ∀ i, AnalyticSet (s i)) : AnalyticSet (⋂ i, s i) := by
  have h : AnalyticSet (⋂ i : Option ι, i.elim univ s) := by
    refine AnalyticSet.iInter fun i => ?_
    cases i with
    | none => exact isClosed_univ.analyticSet
    | some i => exact hs i
  convert h using 1
  ext z
  simp [Option.forall]

private theorem analytic_inter {Z : Type*} [TopologicalSpace Z] [PolishSpace Z] {s t : Set Z}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∩ t) := by
  rw [inter_eq_iInter]
  exact analytic_iInter fun b => by cases b <;> assumption

private theorem analytic_union {Z : Type*} [TopologicalSpace Z] {s t : Set Z}
    (hs : AnalyticSet s) (ht : AnalyticSet t) : AnalyticSet (s ∪ t) := by
  rw [union_eq_iUnion]
  exact AnalyticSet.iUnion fun b => by cases b <;> assumption

private theorem analytic_isOpen {Z : Type*} [TopologicalSpace Z] [PolishSpace Z] {s : Set Z}
    (hs : IsOpen s) : AnalyticSet s := by
  simpa using hs.analyticSet_image continuous_id

/-- The Novikov separation theorem. -/
private theorem novikov {Y : Type*} [TopologicalSpace Y] [T2Space Y] [MeasurableSpace Y]
    [OpensMeasurableSpace Y] (A : ℕ → Set Y) (hA : ∀ n, AnalyticSet (A n)) (h : ⋂ n, A n = ∅) :
    ∃ B : ℕ → Set Y, (∀ n, MeasurableSet (B n)) ∧ (∀ n, A n ⊆ B n) ∧ ⋂ n, B n = ∅ := by
  classical
  let Sep : (ℕ → Set Y) → Prop := fun S =>
    ∃ B : ℕ → Set Y, (∀ n, MeasurableSet (B n)) ∧ (∀ n, S n ⊆ B n) ∧ ⋂ n, B n = ∅
  change Sep A
  by_cases he : ∃ n, A n = ∅
  · obtain ⟨n, hn⟩ := he
    refine ⟨update (fun _ => univ) n ∅, fun m => ?_, fun m => ?_, ?_⟩
    · rcases eq_or_ne m n with rfl | hm
      · simp
      · simp [hm]
    · rcases eq_or_ne m n with rfl | hm
      · simp [hn]
      · simp [hm]
    · exact subset_empty_iff.1 ((iInter_subset _ n).trans (by simp))
  have hf : ∀ n, ∃ f : (ℕ → ℕ) → Y, Continuous f ∧ range f = A n := by
    exact fun n => exists_nat_range (hA n) (ne_empty_iff_nonempty.1 fun h => he ⟨n, h⟩)
  choose f hfc hfr using hf
  by_contra hns
  have split : ∀ (S : ℕ → Set Y) (j : ℕ) (P : ℕ → Set Y), S j ⊆ ⋃ m, P m →
      (∀ m, Sep (update S j (P m))) → Sep S := by
    intro S j P hP hm
    choose B hB hsub hemp using hm
    refine ⟨fun n => if n = j then ⋃ m, B m j else ⋂ m, B m n, fun n => ?_, fun n => ?_, ?_⟩
    · dsimp only
      split
      · exact MeasurableSet.iUnion fun m => hB m j
      · exact MeasurableSet.iInter fun m => hB m n
    · dsimp only
      split
      · rename_i hn
        subst hn
        exact hP.trans (iUnion_mono fun m => by simpa using hsub m n)
      · rename_i hn
        exact subset_iInter fun m => by simpa [hn] using hsub m n
    · refine eq_empty_of_forall_notMem fun y hy => ?_
      rw [mem_iInter] at hy
      have h1 := hy j
      rw [ite_eq_left rfl, mem_iUnion] at h1
      obtain ⟨m, h1⟩ := h1
      have h2 : y ∈ ⋂ n, B m n := by
        refine mem_iInter.2 fun n => ?_
        rcases eq_or_ne n j with rfl | hn
        · exact h1
        · have := hy n
          rw [ite_eq_right hn, mem_iInter] at this
          exact this m
      rw [hemp m] at h2
      exact h2
  let S : ℕ → (ℕ → ℕ → ℕ) → ℕ → Set Y := fun k c n => f n '' PiNat.cylinder (c n) (k - n)
  have step : ∀ k c, ¬ Sep (S k c) →
      ∃ c' : ℕ → ℕ → ℕ, (∀ n, c' n ∈ PiNat.cylinder (c n) (k - n)) ∧ ¬ Sep (S (k + 1) c') := by
    intro k c hc
    have aux : ∀ j, ∃ c' : ℕ → ℕ → ℕ, (∀ n, c' n ∈ PiNat.cylinder (c n) (k - n)) ∧
        ¬ Sep (fun n => f n '' PiNat.cylinder (c' n) (if n < j then k + 1 - n else k - n)) := by
      intro j
      induction j with
      | zero => exact ⟨c, fun n => PiNat.self_mem_cylinder _ _, by simpa [S] using hc⟩
      | succ j ih =>
        obtain ⟨c', h1, h2⟩ := ih
        by_cases hj : j ≤ k
        swap
        · refine ⟨c', h1, ?_⟩
          have : (fun n => f n '' PiNat.cylinder (c' n) (if n < j + 1 then k + 1 - n else k - n)) =
              fun n => f n '' PiNat.cylinder (c' n) (if n < j then k + 1 - n else k - n) := by
            funext n
            rcases eq_or_ne n j with rfl | hn
            · rw [ite_eq_left (by omega), ite_eq_right (by omega), show k + 1 - n = 0 by omega,
                show k - n = 0 by omega]
            · simp only [show n < j + 1 ↔ n < j by omega]
          rwa [this]
        have hk : k + 1 - j = (k - j) + 1 := by omega
        have hex : ∃ m, ¬ Sep (update
            (fun n => f n '' PiNat.cylinder (c' n) (if n < j then k + 1 - n else k - n)) j
            (f j '' PiNat.cylinder (update (c' j) (k - j) m) (k - j + 1))) := by
          by_contra hall
          push Not at hall
          refine h2 (split _ j _ ?_ hall)
          rw [ite_eq_right (lt_irrefl j), ← image_iUnion]
          exact image_mono (PiNat.iUnion_cylinder_update (c' j) (k - j)).ge
        obtain ⟨m, hm⟩ := hex
        refine ⟨update c' j (update (c' j) (k - j) m), fun n => ?_, ?_⟩
        · rcases eq_or_ne n j with rfl | hn
          · rw [update_self, PiNat.mem_cylinder_iff]
            intro i hi
            rw [update_of_ne hi.ne]
            exact PiNat.mem_cylinder_iff.1 (h1 n) i hi
          · rw [update_of_ne hn]
            exact h1 n
        · convert hm using 2
          funext n
          rcases eq_or_ne n j with rfl | hn
          · rw [update_self, update_self, ite_eq_left (by omega), hk]
          · rw [update_of_ne hn, update_of_ne hn]
            simp only [show n < j + 1 ↔ n < j by omega]
    obtain ⟨c', h1, h2⟩ := aux (k + 1)
    refine ⟨c', h1, ?_⟩
    have : S (k + 1) c' =
        fun n => f n '' PiNat.cylinder (c' n) (if n < k + 1 then k + 1 - n else k - n) := by
      funext n
      simp only [S]
      split_ifs
      · rfl
      · rw [show k + 1 - n = 0 by omega, show k - n = 0 by omega]
    rwa [this]
  have h0 : ¬ Sep (S 0 fun _ _ => 0) := by
    have : S 0 (fun _ _ => 0) = A := by
      funext n
      simp [S, hfr]
    rwa [this]
  choose! next hnext hsep using step
  let c : ℕ → ℕ → ℕ → ℕ := fun k => Nat.rec (fun _ _ => 0) (fun k c => next k c) k
  have hc : ∀ k, ¬ Sep (S k (c k)) := fun k => by
    induction k with
    | zero => exact h0
    | succ k ih => exact hsep k (c k) ih
  have hcs : ∀ k n, c (k + 1) n ∈ PiNat.cylinder (c k n) (k - n) :=
    fun k n => hnext k (c k) (hc k) n
  have hstab : ∀ n i k, n + i + 1 ≤ k → c k n i = c (n + i + 1) n i := by
    intro n i k hk
    induction k, hk using Nat.le_induction with
    | base => rfl
    | succ k hk ih =>
      rw [← ih]
      exact PiNat.mem_cylinder_iff.1 (hcs k n) i (by omega)
  let x : ℕ → ℕ → ℕ := fun n i => c (n + i + 1) n i
  have hx : ∀ n k, PiNat.cylinder (c k n) (k - n) ⊆ PiNat.cylinder (x n) (k - n) := by
    intro n k z hz
    rw [PiNat.mem_cylinder_iff] at hz ⊢
    intro i hi
    rw [hz i hi]
    exact hstab n i k (by omega)
  have hne : ∃ j, f j (x j) ≠ f 0 (x 0) := by
    by_contra hall
    push Not at hall
    have : f 0 (x 0) ∈ ⋂ n, A n := mem_iInter.2 fun n => by
      rw [← hfr n, ← hall n]
      exact mem_range_self _
    rw [h] at this
    exact this
  obtain ⟨j, hj⟩ := hne
  obtain ⟨U, V, hU, hV, hjU, h0V, hUV⟩ := t2_separation hj
  have key : ∀ n (W : Set Y), IsOpen W → f n (x n) ∈ W →
      ∀ᶠ k in atTop, S k (c k) n ⊆ W := by
    intro n W hW hmem
    obtain ⟨_, ⟨z, m, rfl⟩, hz, hsub⟩ :=
      (PiNat.isTopologicalBasis_cylinders fun _ : ℕ => ℕ).exists_subset_of_mem_open
        (a := x n) hmem (hW.preimage (hfc n))
    filter_upwards [eventually_ge_atTop (m + n)] with k hk
    rintro _ ⟨w, hw, rfl⟩
    refine hsub ?_
    rw [← PiNat.mem_cylinder_iff_eq.1 hz]
    exact PiNat.cylinder_anti _ (by omega) (hx n k hw)
  obtain ⟨k, hk1, hk2⟩ := ((key j U hU hjU).and (key 0 V hV h0V)).exists
  have hj0 : j ≠ 0 := fun h => hj (by rw [h])
  refine hc k ⟨fun n => if n = j then U else if n = 0 then V else univ,
    fun n => ?_, fun n => ?_, ?_⟩
  · dsimp only
    split_ifs
    exacts [hU.measurableSet, hV.measurableSet, MeasurableSet.univ]
  · dsimp only
    split_ifs with h1 h2
    · rw [h1]
      exact hk1
    · rw [h2]
      exact hk2
    · exact subset_univ _
  · refine eq_empty_of_forall_notMem fun y hy => ?_
    rw [mem_iInter] at hy
    have h1 := hy j
    have h2 := hy 0
    rw [ite_eq_left rfl] at h1
    rw [ite_eq_right hj0.symm, ite_eq_left rfl] at h2
    exact disjoint_left.1 hUV h1 h2

/-- Reduction of a countable coanalytic cover of an analytic set. -/
private theorem reduction {Y ι : Type*} [TopologicalSpace Y] [PolishSpace Y] [MeasurableSpace Y]
    [OpensMeasurableSpace Y] [Countable ι] {Z : Set Y} (hZ : AnalyticSet Z) (C : ι → Set Y)
    (hC : ∀ i, AnalyticSet (C i)ᶜ) (hZC : Z ⊆ ⋃ i, C i) :
    ∃ T : ι → Set Y, (∀ i, MeasurableSet (T i)) ∧ (∀ i, T i ⊆ C i) ∧ Z ⊆ ⋃ i, T i := by
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ι)
  let A : ℕ → Set Y := fun n => (e n).elim Z fun i => (C i)ᶜ
  have hA : ∀ n, AnalyticSet (A n) := fun n => by
    simp only [A]
    cases e n with
    | none => exact hZ
    | some i => exact hC i
  have hemp : ⋂ n, A n = ∅ := by
    refine eq_empty_of_forall_notMem fun y hy => ?_
    rw [mem_iInter] at hy
    obtain ⟨n, hn⟩ := he none
    have h1 : y ∈ Z := by simpa [A, hn] using hy n
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hZC h1)
    obtain ⟨m, hm⟩ := he (some i)
    have h2 : y ∉ C i := by simpa [A, hm] using hy m
    exact h2 hi
  obtain ⟨B, hB, hAB, hBe⟩ := novikov A hA hemp
  refine ⟨fun i => ⋃ n, ⋃ (_ : e n = some i), (B n)ᶜ, fun i => ?_, fun i => ?_, fun y hy => ?_⟩
  · exact MeasurableSet.iUnion fun n => MeasurableSet.iUnion fun _ => (hB n).compl
  · refine iUnion₂_subset fun n hn => compl_subset_comm.1 ?_
    have := hAB n
    simpa [A, hn] using this
  · have : y ∉ ⋂ n, B n := by simp [hBe]
    rw [mem_iInter, not_forall] at this
    obtain ⟨n, hn⟩ := this
    cases hen : e n with
    | none => exact absurd (hAB n (by simpa [A, hen] using hy)) hn
    | some i => exact mem_iUnion.2 ⟨i, mem_iUnion₂.2 ⟨n, hen, hn⟩⟩

/-- Reduction of a cover by coanalytic rectangles with open second factor. -/
private theorem reduction_prod {X Y ι : Type*} [TopologicalSpace X] [PolishSpace X]
    [MeasurableSpace X] [BorelSpace X] [TopologicalSpace Y] [PolishSpace Y] [MeasurableSpace Y]
    [BorelSpace Y] [Countable ι] {Z : Set (X × Y)} (hZ : AnalyticSet Z) (U : ι → Set X)
    (V : ι → Set Y) (hU : ∀ i, AnalyticSet (U i)ᶜ) (hV : ∀ i, IsOpen (V i))
    (hZUV : Z ⊆ ⋃ i, U i ×ˢ V i) :
    ∃ R : ι → Set X, (∀ i, MeasurableSet (R i)) ∧ (∀ i, R i ⊆ U i) ∧ Z ⊆ ⋃ i, R i ×ˢ V i := by
  have hC : ∀ i, AnalyticSet (U i ×ˢ V i)ᶜ := fun i => by
    have : (U i ×ˢ V i)ᶜ = Prod.fst ⁻¹' (U i)ᶜ ∪ Prod.snd ⁻¹' (V i)ᶜ := by
      ext p
      simp [mem_prod, imp_iff_not_or]
    rw [this]
    exact analytic_union ((hU i).preimage continuous_fst)
      ((hV i).isClosed_compl.preimage continuous_snd).analyticSet
  obtain ⟨T, hT, hTsub, hZT⟩ := reduction hZ _ hC hZUV
  have hR : ∀ i, ∃ R : Set X, Prod.fst '' T i ⊆ R ∧ Disjoint (U i)ᶜ R ∧ MeasurableSet R := by
    intro i
    refine AnalyticSet.measurablySeparable ((hT i).analyticSet.image_of_continuous continuous_fst)
      (hU i) (disjoint_left.2 ?_)
    rintro _ ⟨p, hp, rfl⟩ h
    exact h (hTsub i hp).1
  choose R hR1 hR2 hR3 using hR
  refine ⟨R, hR3, fun i x hx => by_contra fun h => disjoint_left.1 (hR2 i) h hx, fun p hp => ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hZT hp)
  exact mem_iUnion.2 ⟨i, hR1 i ⟨p, hi, rfl⟩, (hTsub i hi).2⟩

/-- The rank of a well-founded analytic relation is bounded below `ω₁`. -/
private theorem kunen_martin {Z : Type} [TopologicalSpace Z] [T2Space Z] (r : Z → Z → Prop)
    [hwfr : WellFounded r] (hr : AnalyticSet {p : Z × Z | r p.1 p.2}) :
    ∃ α < ω₁, ∀ z, WellFounded.rank r z < α := by
  have countable_rank : ∀ {N : Type} [Countable N] (s : N → N → Prop) [hs : WellFounded s] (n : N),
      WellFounded.rank s n < ω₁ := by
    intro N _ s _ n
    induction n using (‹WellFounded s›).induction with
    | h n ih =>
      rw [WellFounded.rank_eq]
      exact Ordinal.iSup_lt_omega_one fun m => (Cardinal.isSuccLimit_omega 1).succ_lt
        (ih m.val m.property)
  have one : (0 : Ordinal) < ω₁ := Ordinal.omega_pos 1
  rcases eq_empty_or_nonempty {p : Z × Z | r p.1 p.2} with hr' | hne
  · have hr := hr'
    refine ⟨Order.succ 0, (Cardinal.isSuccLimit_omega 1).succ_lt one, fun z => ?_⟩
    rw [Order.lt_succ_iff, WellFounded.rank_eq]
    refine Ordinal.iSup_le fun m => ?_
    have : (m.val, z) ∈ {p : Z × Z | r p.1 p.2} := m.property
    rw [hr] at this
    exact this.elim
  obtain ⟨g, hg, hrange⟩ := exists_nat_range hr hne
  have hgr : ∀ w, r (g w).1 (g w).2 := fun w => by
    have : g w ∈ range g := mem_range_self w
    rwa [hrange] at this
  have hsur : ∀ a b, r a b → ∃ w, g w = (a, b) := fun a b h => by
    have : (a, b) ∈ range g := by
      rw [hrange]
      exact h
    exact this
  let Compat : (ℕ → ℕ → ℕ) → ℕ → Prop := fun w k => ∀ i, i + 1 < k → (g (w (i + 1))).2 = (g (w i)).1
  let Agree : (k : ℕ) → (Fin k → Fin k → ℕ) → (ℕ → ℕ → ℕ) → Prop :=
    fun k a w => ∀ i j : Fin k, w i j = a i j
  let N := Σ k, {a : Fin k → Fin k → ℕ // ∃ w, Agree k a w ∧ Compat w k}
  let child : N → N → Prop := fun c n =>
    c.1 = n.1 + 1 ∧ ∀ (i j : ℕ) (hi : i < n.1) (hj : j < n.1) (hi' : i < c.1) (hj' : j < c.1),
      c.2.val ⟨i, hi'⟩ ⟨j, hj'⟩ = n.2.val ⟨i, hi⟩ ⟨j, hj⟩
  have hwf : WellFounded child := by
    rw [wellFounded_iff_isEmpty_descending_chain]
    refine ⟨fun ⟨s, hs⟩ => ?_⟩
    have hlen : ∀ m, (s m).1 = (s 0).1 + m := fun m => by
      induction m with
      | zero => rfl
      | succ m ih => rw [(hs m).1, ih, add_assoc]
    have hstab : ∀ m m', m ≤ m' → ∀ (i j : ℕ) (hi : i < (s m).1) (hj : j < (s m).1),
        ∃ (hi' : i < (s m').1) (hj' : j < (s m').1),
          (s m').2.val ⟨i, hi'⟩ ⟨j, hj'⟩ = (s m).2.val ⟨i, hi⟩ ⟨j, hj⟩ := by
      intro m m' hmm i j hi hj
      induction m', hmm using Nat.le_induction with
      | base => exact ⟨hi, hj, rfl⟩
      | succ m' _ ih =>
        obtain ⟨hi', hj', he⟩ := ih
        have h1 := (hs m').1
        refine ⟨by omega, by omega, ?_⟩
        rw [(hs m').2 i j hi' hj', he]
    let w : ℕ → ℕ → ℕ := fun i j =>
      (s (i + j + 1)).2.val ⟨i, by rw [hlen]; omega⟩ ⟨j, by rw [hlen]; omega⟩
    have hw : ∀ m (i j : ℕ) (hi : i < (s m).1) (hj : j < (s m).1),
        (s m).2.val ⟨i, hi⟩ ⟨j, hj⟩ = w i j := by
      intro m i j hi hj
      have hi0 : i < (s (i + j + 1)).1 := by rw [hlen]; omega
      have hj0 : j < (s (i + j + 1)).1 := by rw [hlen]; omega
      obtain ⟨_, _, h1⟩ := hstab m (max m (i + j + 1)) (le_max_left _ _) i j hi hj
      obtain ⟨_, _, h2⟩ := hstab (i + j + 1) (max m (i + j + 1)) (le_max_right _ _) i j hi0 hj0
      exact h1.symm.trans h2
    choose v hv1 hv2 using fun m => (s m).2.property
    have hvw : ∀ i, Tendsto (fun m => v m i) atTop (𝓝 (w i)) := by
      intro i
      rw [tendsto_pi_nhds]
      intro j
      refine tendsto_nhds_of_eventually_eq ?_
      filter_upwards [eventually_gt_atTop (i + j)] with m hm
      have hi : i < (s m).1 := by rw [hlen]; omega
      have hj : j < (s m).1 := by rw [hlen]; omega
      exact (hv1 m ⟨i, hi⟩ ⟨j, hj⟩).trans (hw m i j hi hj)
    have hcomp : ∀ i, (g (w (i + 1))).2 = (g (w i)).1 := by
      intro i
      refine tendsto_nhds_unique
        ((continuous_snd.comp hg).continuousAt.tendsto.comp (hvw (i + 1)))
        (((continuous_fst.comp hg).continuousAt.tendsto.comp (hvw i)).congr' ?_)
      filter_upwards [eventually_gt_atTop (i + 1)] with m hm
      exact (hv2 m i (by rw [hlen]; omega)).symm
    have := wellFounded_iff_isEmpty_descending_chain.1 hwfr
    refine this.false ⟨fun i => (g (w i)).1, fun i => ?_⟩
    have := hgr (w (i + 1))
    rwa [hcomp i] at this
  have : WellFounded child := hwf
  have node_of : ∀ (w : ℕ → ℕ → ℕ) (k : ℕ), Compat w k →
      ∃ n : N, n.1 = k ∧ ∀ (i j : ℕ) (hi : i < n.1) (hj : j < n.1),
        n.2.val ⟨i, hi⟩ ⟨j, hj⟩ = w i j :=
    fun w k h => ⟨⟨k, fun i j => w i j, w, fun _ _ => rfl, h⟩, rfl, fun _ _ _ _ => rfl⟩
  have bound : ∀ (z : Z) (w : ℕ → ℕ → ℕ) (k : ℕ) (n : N), Compat w (k + 1) → (g (w k)).1 = z →
      n.1 = k + 1 → (∀ (i j : ℕ) (hi : i < n.1) (hj : j < n.1), n.2.val ⟨i, hi⟩ ⟨j, hj⟩ = w i j) →
      WellFounded.rank r z ≤ WellFounded.rank child n := by
    intro z
    induction z using hwfr.induction with
    | h z ih =>
      intro w k n hcomp hz hn1 hn2
      rw [WellFounded.rank_eq r z]
      refine Ordinal.iSup_le fun ⟨z', hz'⟩ => Order.succ_le_of_lt ?_
      obtain ⟨v, hv⟩ := hsur z' z hz'
      let w' := update w (k + 1) v
      have hw' : Compat w' (k + 1 + 1) := by
        intro i hi
        rcases lt_or_eq_of_le (show i ≤ k by omega) with hik | rfl
        · simp only [w', update_of_ne (show i + 1 ≠ k + 1 by omega),
            update_of_ne (show i ≠ k + 1 by omega)]
          exact hcomp i (by omega)
        · simp only [w', update_self, update_of_ne (show i ≠ i + 1 by omega), hv, hz]
      obtain ⟨n', hn'1, hn'2⟩ := node_of w' (k + 1 + 1) hw'
      have hch : child n' n := by
        refine ⟨by omega, fun i j hi hj hi' hj' => ?_⟩
        rw [hn'2 i j hi' hj', hn2 i j hi hj]
        simp only [w', update_of_ne (show i ≠ k + 1 by omega)]
      refine lt_of_le_of_lt (ih z' hz' w' (k + 1) n' hw' ?_ hn'1 hn'2)
        (WellFounded.rank_lt_of_rel hch)
      simp [w', hv]
  refine ⟨Order.succ (⨆ n : N, Order.succ (WellFounded.rank child n)), ?_, fun z => ?_⟩
  · refine (Cardinal.isSuccLimit_omega 1).succ_lt (Ordinal.iSup_lt_omega_one fun n => ?_)
    exact (Cardinal.isSuccLimit_omega 1).succ_lt (countable_rank child n)
  rw [Order.lt_succ_iff, WellFounded.rank_eq]
  refine Ordinal.iSup_le fun ⟨z', hz'⟩ => ?_
  obtain ⟨v, hv⟩ := hsur z' z hz'
  have hcomp : Compat (fun _ => v) (0 + 1) := fun i hi => by omega
  obtain ⟨n, hn1, hn2⟩ := node_of (fun _ => v) (0 + 1) hcomp
  refine le_trans (Order.succ_le_succ (bound z' (fun _ => v) 0 n hcomp ?_ hn1 hn2))
    (Ordinal.le_iSup (fun n : N => Order.succ (WellFounded.rank child n)) n)
  simp [hv]

/-! ### Projections of Borel sets with `Fσ` sections -/

private def pre (p : ℕ → ℕ) (n : ℕ) : List ℕ := List.ofFn fun i : Fin n => p i

private theorem length_pre (p : ℕ → ℕ) (n : ℕ) : (pre p n).length = n := by simp [pre]

private theorem pre_eq_iff (p q : ℕ → ℕ) (n : ℕ) : pre p n = pre q n ↔ ∀ i < n, p i = q i := by
  simp only [pre, List.ofFn_inj, funext_iff, Fin.forall_iff]

private theorem isLocallyConstant_pre (n : ℕ) : IsLocallyConstant fun p => pre p n := by
  refine IsLocallyConstant.iff_exists_open _ |>.2 fun p => ⟨PiNat.cylinder p n,
    PiNat.isOpen_cylinder (fun _ => ℕ) p n, PiNat.self_mem_cylinder p n, fun q hq => ?_⟩
  exact (pre_eq_iff q p n).2 (PiNat.mem_cylinder_iff.1 hq)

section Projection

variable {X Y : Type} [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X]
  [TopologicalSpace Y] [PolishSpace Y] [MetrizableSpace Y] [MeasurableSpace Y]
  [BorelSpace Y]
  (B : Set (X × Y)) (φ : (ℕ → ℕ) → X × Y)

private def fib (x : X) (T : Set (List ℕ)) (s : List ℕ) : Set Y :=
  {y | ∃ p, pre p s.length = s ∧ (∀ n, pre p n ∈ T) ∧ φ p = (x, y)}

private def deriv (x : X) (T : Set (List ℕ)) : Set (List ℕ) :=
  {s | s ∈ T ∧ ∃ y ∈ closure (fib φ x T s), (x, y) ∉ B}

private def stage (x : X) (ξ : Ordinal.{0}) : Set (List ℕ) :=
  {s | ∀ η, ∀ _ : η < ξ, s ∈ deriv B φ x (stage x η)}
termination_by ξ
decreasing_by assumption

omit [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X] [PolishSpace Y]
  [MetrizableSpace Y] [MeasurableSpace Y] [BorelSpace Y] in
private theorem mem_stage (x : X) (ξ : Ordinal.{0}) (s : List ℕ) :
    s ∈ stage B φ x ξ ↔ ∀ η < ξ, s ∈ deriv B φ x (stage B φ x η) := by
  rw [stage]
  exact Iff.rfl

omit [TopologicalSpace X] [PolishSpace X] [MeasurableSpace X] [BorelSpace X] [PolishSpace Y]
  [MetrizableSpace Y] [MeasurableSpace Y] [BorelSpace Y] in
private theorem deriv_mono (x : X) {T T' : Set (List ℕ)} (h : T ⊆ T') :
    deriv B φ x T ⊆ deriv B φ x T' := by
  rintro s ⟨hs, y, hy, hyB⟩
  refine ⟨h hs, y, closure_mono ?_ hy, hyB⟩
  rintro y' ⟨p, h1, h2, h3⟩
  exact ⟨p, h1, fun n => h (h2 n), h3⟩

omit [MeasurableSpace X] [BorelSpace X] [MetrizableSpace Y] [MeasurableSpace Y]
  [BorelSpace Y] in
private theorem analytic_closure_section {Z : Type} [TopologicalSpace Z] [PolishSpace Z]
    {M : Set (Z × Y)} (hM : AnalyticSet M) :
    AnalyticSet {p : Z × Y | p.2 ∈ closure {y | (p.1, y) ∈ M}} := by
  have h : {p : Z × Y | p.2 ∈ closure {y | (p.1, y) ∈ M}} =
      ⋂ V : countableBasis Y, Prod.snd ⁻¹' (V.val)ᶜ ∪
        Prod.fst ⁻¹' (Prod.fst '' (M ∩ Prod.snd ⁻¹' V.val)) := by
    ext p
    simp only [mem_ofPred_eq, mem_iInter, (isBasis_countableBasis Y).mem_closure_iff,
      Subtype.forall]
    refine forall₂_congr fun V _ => ?_
    simp only [mem_union, mem_preimage, mem_compl_iff, ← imp_iff_not_or]
    refine imp_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨y, hyV, hyM⟩
      exact ⟨(p.1, y), ⟨hyM, hyV⟩, rfl⟩
    · rintro ⟨q, ⟨hqM, hqV⟩, hq⟩
      exact ⟨q.2, hqV, by rwa [mem_ofPred_eq, ← hq]⟩
  rw [h]
  have : Countable (countableBasis Y) := (countable_countableBasis Y).to_subtype
  refine analytic_iInter fun V => analytic_union ?_ ?_
  · exact ((isOpen_of_mem_countableBasis V.property).isClosed_compl.preimage
      continuous_snd).analyticSet
  · refine AnalyticSet.preimage ?_ continuous_fst
    refine AnalyticSet.image_of_continuous (analytic_inter hM ?_) continuous_fst
    exact analytic_isOpen ((isOpen_of_mem_countableBasis V.property).preimage continuous_snd)

variable (hB : MeasurableSet B) (hφ : Continuous φ)
include hB hφ

private theorem analytic_deriv {Z : Type} [TopologicalSpace Z] [PolishSpace Z] (π : Z → X)
    (hπ : Continuous π) (T : Z → Set (List ℕ)) (hT : ∀ s, AnalyticSet {z | s ∈ T z})
    (s : List ℕ) : AnalyticSet {z | s ∈ deriv B φ (π z) (T z)} := by
  let M : Set (Z × Y) := {p | p.2 ∈ fib φ (π p.1) (T p.1) s}
  have hM : AnalyticSet M := by
    let N : Set (Z × (ℕ → ℕ)) :=
      {w | pre w.2 s.length = s} ∩ ((⋂ n, {w | pre w.2 n ∈ T w.1}) ∩ {w | π w.1 = (φ w.2).1})
    have hcyl : ∀ n t, IsClopen {w : Z × (ℕ → ℕ) | pre w.2 n = t} := fun n t =>
      ((isLocallyConstant_pre n).isClopen_fiber t).preimage continuous_snd
    have hN : AnalyticSet N := by
      refine analytic_inter (hcyl _ _).isClosed.analyticSet (analytic_inter ?_ ?_)
      · refine analytic_iInter fun n => ?_
        have : {w : Z × (ℕ → ℕ) | pre w.2 n ∈ T w.1} =
            ⋃ t : List ℕ, {w | pre w.2 n = t} ∩ Prod.fst ⁻¹' {z | t ∈ T z} := by
          ext w
          simp
        rw [this]
        exact AnalyticSet.iUnion fun t =>
          analytic_inter (hcyl _ _).isClosed.analyticSet ((hT t).preimage continuous_fst)
      · exact (isClosed_eq (hπ.comp continuous_fst)
          (continuous_fst.comp (hφ.comp continuous_snd))).analyticSet
    have : M = (fun w : Z × (ℕ → ℕ) => (w.1, (φ w.2).2)) '' N := by
      ext ⟨z, y⟩
      constructor
      · rintro ⟨p, h1, h2, h3⟩
        refine ⟨(z, p), ⟨h1, mem_iInter.2 h2, ?_⟩, ?_⟩
        · simp [h3]
        · simp [h3]
      · rintro ⟨⟨z', p⟩, ⟨h1, h2, h3⟩, h⟩
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
        exact ⟨p, h1, mem_iInter.1 h2, Prod.ext h3.symm rfl⟩
    rw [this]
    exact hN.image_of_continuous
      (continuous_fst.prodMk (continuous_snd.comp (hφ.comp continuous_snd)))
  have h : {z | s ∈ deriv B φ (π z) (T z)} = {z | s ∈ T z} ∩
      Prod.fst '' ({p : Z × Y | p.2 ∈ closure {y | (p.1, y) ∈ M}} ∩
        (fun p => (π p.1, p.2)) ⁻¹' Bᶜ) := by
    ext z
    constructor
    · rintro ⟨h1, y, h2, h3⟩
      exact ⟨h1, (z, y), ⟨h2, h3⟩, rfl⟩
    · rintro ⟨h1, p, ⟨h2, h3⟩, rfl⟩
      exact ⟨h1, p.2, h2, h3⟩
  rw [h]
  refine analytic_inter (hT s) (AnalyticSet.image_of_continuous (analytic_inter
    (analytic_closure_section hM) ?_) continuous_fst)
  exact hB.compl.analyticSet.preimage ((hπ.comp continuous_fst).prodMk continuous_snd)

private theorem analytic_stage (ξ : Ordinal.{0}) (hξ : ξ < ω₁) (s : List ℕ) :
    AnalyticSet {x | s ∈ stage B φ x ξ} := by
  induction ξ using WellFoundedLT.induction generalizing s with
  | ind ξ ih =>
    have : {x | s ∈ stage B φ x ξ} = ⋂ η : Iio ξ, {x | s ∈ deriv B φ x (stage B φ x η.val)} := by
      ext x
      simp [mem_stage B φ x ξ]
    rw [this]
    have : Countable (Iio ξ) := (Cardinal.countable_Iio_of_lt_omega_one hξ).to_subtype
    exact analytic_iInter fun η => analytic_deriv B φ hB hφ id continuous_id _
      (fun t => ih η.val η.property (lt_trans η.property hξ) t) s

omit [MeasurableSpace X] [BorelSpace X] [PolishSpace Y] [MetrizableSpace Y]
  [MeasurableSpace Y] [BorelSpace Y] hB in
private theorem nil_notMem_deriv (hφB : ∀ p, φ p ∈ B)
    (hsec : ∀ x, ∃ F : ℕ → Set Y, (∀ n, IsClosed (F n)) ∧ {y | (x, y) ∈ B} = ⋃ n, F n)
    (x : X) (T : Set (List ℕ)) (hT : T ⊆ deriv B φ x T) : [] ∉ deriv B φ x T := by
  rintro ⟨-, y, hy, -⟩
  obtain ⟨F, hF, hFB⟩ := hsec x
  let P : Set (ℕ → ℕ) := {p | (∀ n, pre p n ∈ T) ∧ (φ p).1 = x}
  have hPc : IsClosed P := by
    have : P = (⋂ n, (fun p => pre p n) ⁻¹' T) ∩ {p | (φ p).1 = x} := by
      ext p
      simp [P]
    rw [this]
    refine (isClosed_iInter fun n => ?_).inter (isClosed_eq (continuous_fst.comp hφ)
      continuous_const)
    exact ⟨(isLocallyConstant_pre n) Tᶜ⟩
  have : PolishSpace P := hPc.polishSpace
  have : Nonempty P := by
    obtain ⟨_, p, -, h2, h3⟩ := closure_nonempty_iff.1 ⟨y, hy⟩
    exact ⟨⟨p, h2, by rw [h3]⟩⟩
  have hcover : ⋃ k, {p : P | (φ p.val).2 ∈ F k} = univ := by
    refine eq_univ_of_forall fun p => ?_
    have h1 : (φ p.val).2 ∈ {y | (x, y) ∈ B} := by
      have h3 : φ p.val = (x, (φ p.val).2) := Prod.ext p.property.2 rfl
      rw [mem_ofPred_eq, ← h3]
      exact hφB _
    rw [hFB] at h1
    obtain ⟨k, hk⟩ := mem_iUnion.1 h1
    exact mem_iUnion.2 ⟨k, hk⟩
  obtain ⟨k, p0, hp0⟩ := nonempty_interior_of_iUnion_of_closed (fun k =>
    (hF k).preimage (continuous_snd.comp (hφ.comp continuous_subtypeVal))) hcover
  obtain ⟨U, hU, hUint⟩ := isOpen_induced_iff.1
    (isOpen_interior (s := {p : P | (φ p.val).2 ∈ F k}))
  have hp0U : p0.val ∈ U := by
    have : p0 ∈ Subtype.val ⁻¹' U := by rwa [hUint]
    exact this
  obtain ⟨_, ⟨z, m, rfl⟩, hz, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ => ℕ).exists_subset_of_mem_open hp0U hU
  rw [← PiNat.mem_cylinder_iff_eq.1 hz] at hsub
  have hs : pre p0.val m ∈ T := p0.property.1 m
  obtain ⟨-, y', hy', hyB⟩ := hT hs
  refine hyB ?_
  have hfib : fib φ x T (pre p0.val m) ⊆ F k := by
    rintro w ⟨p, h1, h2, h3⟩
    rw [length_pre, pre_eq_iff] at h1
    have hpP : p ∈ P := ⟨h2, by rw [h3]⟩
    have hpU : (⟨p, hpP⟩ : P) ∈ Subtype.val ⁻¹' U := hsub (PiNat.mem_cylinder_iff.2 h1)
    rw [hUint] at hpU
    have : (φ p).2 ∈ F k := interior_subset (s := {p : P | (φ p.val).2 ∈ F k}) hpU
    rwa [h3] at this
  have h4 : y' ∈ F k := closure_minimal hfib (hF k) hy'
  have : y' ∈ {y | (x, y) ∈ B} := by
    rw [hFB]
    exact mem_iUnion.2 ⟨k, h4⟩
  exact this

private theorem stage_bounded (hφB : ∀ p, φ p ∈ B)
    (hsec : ∀ x, ∃ F : ℕ → Set Y, (∀ n, IsClosed (F n)) ∧ {y | (x, y) ∈ B} = ⋃ n, F n) :
    ∃ α < ω₁, ∀ x, [] ∉ stage B φ x α := by
  let T : X × (List ℕ → Bool) → Set (List ℕ) := fun z => {s | z.2 s = true}
  let r : X × (List ℕ → Bool) → X × (List ℕ → Bool) → Prop := fun z' z =>
    z'.1 = z.1 ∧ [] ∈ T z ∧ T z ⊆ deriv B φ z'.1 (T z')
  have hbool : ∀ (s : List ℕ) (b : Bool),
      IsClosed {z : X × (List ℕ → Bool) | z.2 s = b} := fun s b =>
    isClosed_eq ((continuous_apply s).comp continuous_snd) continuous_const
  have hr : WellFounded r := by
    rw [wellFounded_iff_isEmpty_descending_chain]
    refine ⟨fun ⟨f, hf⟩ => ?_⟩
    have hx : ∀ n, (f n).1 = (f 0).1 := fun n => by
      induction n with
      | zero => rfl
      | succ n ih => rw [(hf n).1, ih]
    let U := ⋃ n, T (f n)
    have hU : U ⊆ deriv B φ (f 0).1 U := by
      refine iUnion_subset fun n => (hf n).2.2.trans ?_
      rw [hx]
      exact deriv_mono B φ _ (subset_iUnion (fun n => T (f n)) _)
    refine nil_notMem_deriv B φ hφ hφB hsec (f 0).1 U hU (hU ?_)
    exact mem_iUnion.2 ⟨0, (hf 0).2.1⟩
  have : WellFounded r := hr
  have hra : AnalyticSet {p : (X × (List ℕ → Bool)) × (X × (List ℕ → Bool)) | r p.1 p.2} := by
    have h : {p : (X × (List ℕ → Bool)) × (X × (List ℕ → Bool)) | r p.1 p.2} =
        {p | p.1.1 = p.2.1} ∩ ((Prod.snd ⁻¹' {z | z.2 [] = true}) ∩
          ⋂ s : List ℕ, Prod.snd ⁻¹' {z | z.2 s = false} ∪
            {p | s ∈ deriv B φ p.1.1 (T p.1)}) := by
      ext p
      simp only [r, T, mem_inter_iff, mem_ofPred_eq, mem_preimage, mem_iInter, mem_union]
      refine and_congr_right fun _ => and_congr_right fun _ => ?_
      refine forall_congr' fun s => ?_
      rcases Bool.eq_false_or_eq_true (p.2.2 s) with h | h <;> simp [h]
    rw [h]
    refine analytic_inter (isClosed_eq (continuous_fst.comp continuous_fst)
      (continuous_fst.comp continuous_snd)).analyticSet (analytic_inter
      ((hbool _ _).preimage continuous_snd).analyticSet (analytic_iInter fun s =>
        analytic_union ((hbool _ _).preimage continuous_snd).analyticSet ?_))
    refine analytic_deriv B φ hB hφ (Z := (X × (List ℕ → Bool)) × X × (List ℕ → Bool))
      (fun p => p.1.1) (continuous_fst.comp continuous_fst) (fun p => T p.1) (fun t => ?_) s
    exact ((hbool t true).preimage continuous_fst).analyticSet
  obtain ⟨α, hα, hb⟩ := kunen_martin r hra
  refine ⟨α, hα, fun x hx => ?_⟩
  classical
  let χ : Ordinal → X × (List ℕ → Bool) := fun ξ => (x, fun s => decide (s ∈ stage B φ x ξ))
  have hχ : ∀ ξ, T (χ ξ) = stage B φ x ξ := fun ξ => by
    ext s
    simp [T, χ]
  have key : ∀ ξ, [] ∈ stage B φ x ξ → ξ ≤ WellFounded.rank r (χ ξ) := by
    intro ξ
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      intro h
      refine le_of_forall_lt fun η hη => ?_
      have hsub : stage B φ x ξ ⊆ stage B φ x η := fun s hs => by
        rw [mem_stage] at hs ⊢
        exact fun θ hθ => hs θ (hθ.trans hη)
      refine lt_of_le_of_lt (ih η hη (hsub h)) (WellFounded.rank_lt_of_rel ?_)
      refine ⟨rfl, by rwa [hχ], ?_⟩
      rw [hχ, hχ]
      exact fun s hs => (mem_stage B φ x ξ s).1 hs η hη
  exact (hb (χ α)).not_ge (key α hx)

omit hB hφ [PolishSpace X] [BorelSpace X] [PolishSpace Y] [MetrizableSpace Y]
  [BorelSpace Y] in
private def Cov (W : Set (X × List ℕ)) : Prop :=
  ∃ 𝓜 : Set (Set (X × Y)), 𝓜.Countable ∧
    (∀ M ∈ 𝓜, AnalyticSet M ∧ ∀ x, ∀ y ∈ closure {y | (x, y) ∈ M}, (x, y) ∈ B) ∧
    ∀ p n, ((φ p).1, pre p n) ∈ W → φ p ∈ ⋃₀ 𝓜

private theorem cov_of_stage (ξ : Ordinal.{0}) (hξ : ξ < ω₁) (W : Set (X × List ℕ))
    (hW : ∀ s, MeasurableSet {x | (x, s) ∈ W}) (hWS : ∀ x s, (x, s) ∈ W → s ∉ stage B φ x ξ) :
    Cov B φ W := by
  induction ξ using WellFoundedLT.induction generalizing W with
  | ind ξ ih =>
    have : Countable (Iio ξ) := (Cardinal.countable_Iio_of_lt_omega_one hξ).to_subtype
    have hcoan : ∀ η < ξ, ∀ s, AnalyticSet {x | s ∉ deriv B φ x (stage B φ x η)}ᶜ := by
      intro η hη s
      have : {x | s ∉ deriv B φ x (stage B φ x η)}ᶜ =
          {x | s ∈ deriv B φ x (stage B φ x η)} := by
        ext x
        simp
      rw [this]
      exact analytic_deriv B φ hB hφ id continuous_id _
        (fun t => analytic_stage B φ hB hφ η (hη.trans hξ) t) s
    have hsplit : ∀ s, ∃ T : Iio ξ → Set X, (∀ η, MeasurableSet (T η)) ∧
        (∀ η, T η ⊆ {x | s ∉ deriv B φ x (stage B φ x η.val)}) ∧ {x | (x, s) ∈ W} ⊆ ⋃ η, T η := by
      intro s
      refine reduction (hW s).analyticSet _ (fun η => hcoan η.val η.property s) fun x hx => ?_
      have := hWS x s hx
      rw [mem_stage] at this
      push Not at this
      obtain ⟨η, hη, h⟩ := this
      exact mem_iUnion.2 ⟨⟨η, hη⟩, h⟩
    choose Ws hWs hWsub hWcov using hsplit
    have main : ∀ η : Iio ξ, Cov B φ {w | w.1 ∈ Ws w.2 η ∧ (w.1, w.2) ∈ W} := by
      intro η
      have hlt : η.val < ω₁ := lt_trans η.property hξ
      let Ω : List ℕ → Set X := fun t => {x | t ∉ stage B φ x η.val}
      have hΩ : ∀ t, AnalyticSet (Ω t)ᶜ := fun t => by
        have : (Ω t)ᶜ = {x | t ∈ stage B φ x η.val} := by
          ext x
          simp [Ω]
        rw [this]
        exact analytic_stage B φ hB hφ η.val hlt t
      let Ws' : List ℕ → Set X := fun s => Ws s η ∩ {x | (x, s) ∈ W}
      have hWs' : ∀ s, MeasurableSet (Ws' s) := fun s => (hWs s η).inter (hW s)
      have : Countable (countableBasis Y) := (countable_countableBasis Y).to_subtype
      have refl : ∀ s, ∃ V : List ℕ → Set X, (∀ t, MeasurableSet (V t)) ∧ (∀ t, V t ⊆ Ω t) ∧
          ∀ x ∈ Ws' s, ∀ y, (x, y) ∉ B → y ∈ closure {y | ∃ p, pre p s.length = s ∧
            (∀ n, x ∉ V (pre p n)) ∧ φ p = (x, y)} → False := by
        intro s
        let M : Set (X × Y) := {w | w.2 ∈ fib φ w.1 (stage B φ w.1 η.val) s}
        let U : countableBasis Y → Set X := fun i =>
          (Prod.fst '' (M ∩ Prod.snd ⁻¹' i.val))ᶜ
        have hM : AnalyticSet M := by
          have : M = φ '' ({p | pre p s.length = s} ∩ ⋂ n, {p | pre p n ∈
              stage B φ (φ p).1 η.val}) := by
            ext ⟨x, y⟩
            constructor
            · rintro ⟨p, h1, h2, h3⟩
              refine ⟨p, ⟨h1, mem_iInter.2 fun n => ?_⟩, h3⟩
              simpa [h3] using h2 n
            · rintro ⟨p, ⟨h1, h2⟩, h3⟩
              refine ⟨p, h1, fun n => ?_, h3⟩
              simpa [h3] using mem_iInter.1 h2 n
          rw [this]
          have hcyl : ∀ n t, IsClopen {p : ℕ → ℕ | pre p n = t} := fun n t =>
            (isLocallyConstant_pre n).isClopen_fiber t
          refine (analytic_inter (hcyl _ _).isClosed.analyticSet
            (analytic_iInter fun n => ?_)).image_of_continuous hφ
          have : {p | pre p n ∈ stage B φ (φ p).1 η.val} =
              ⋃ t : List ℕ, {p | pre p n = t} ∩ (fun p => (φ p).1) ⁻¹'
                {x | t ∈ stage B φ x η.val} := by
            ext p
            simp
          rw [this]
          exact AnalyticSet.iUnion fun t => analytic_inter (hcyl _ _).isClosed.analyticSet
            ((analytic_stage B φ hB hφ η.val hlt t).preimage (continuous_fst.comp hφ))
        have hUan : ∀ i, AnalyticSet (U i)ᶜ := fun i => by
          simp only [U, compl_compl]
          refine AnalyticSet.image_of_continuous (analytic_inter hM ?_) continuous_fst
          exact analytic_isOpen ((isOpen_of_mem_countableBasis i.property).preimage continuous_snd)
        have hZ : AnalyticSet (Prod.fst ⁻¹' Ws' s ∩ Bᶜ : Set (X × Y)) :=
          ((measurable_fst (hWs' s)).inter hB.compl).analyticSet
        obtain ⟨R, hR, hRU, hZR⟩ := reduction_prod hZ U (fun i => i.val) hUan
            (fun i => isOpen_of_mem_countableBasis i.property) (by
          rintro ⟨x, y⟩ ⟨hx, hy⟩
          have hnd := hWsub s η hx.1
          have hcl : y ∉ closure {y | (x, y) ∈ M} := by
            intro hcl
            by_cases hs : s ∈ stage B φ x η.val
            · exact hnd ⟨hs, y, hcl, hy⟩
            · obtain ⟨_, p, h1, h2, -⟩ := closure_nonempty_iff.1 ⟨y, hcl⟩
              exact hs (h1 ▸ h2 s.length)
          rw [(isBasis_countableBasis Y).mem_closure_iff] at hcl
          push Not at hcl
          obtain ⟨o, ho, hyo, hemp⟩ := hcl
          refine mem_iUnion.2 ⟨⟨o, ho⟩, ?_, hyo⟩
          rintro ⟨⟨x', y'⟩, ⟨hxy, hy'⟩, rfl⟩
          have : y' ∈ o ∩ {y | (x', y) ∈ M} := ⟨hy', hxy⟩
          rw [hemp] at this
          exact this)
        let G : Set (ℕ → ℕ) := {p | pre p s.length = s} ∩
          ⋃ i, (fun p => (φ p).1) ⁻¹' R i ∩ (fun p => (φ p).2) ⁻¹' i.val
        have hGm : MeasurableSet G := by
          refine ((isLocallyConstant_pre _).isClopen_fiber s).isClosed.measurableSet.inter
            (MeasurableSet.iUnion fun i => ?_)
          exact ((continuous_fst.comp hφ).measurable (hR i)).inter
            ((isOpen_of_mem_countableBasis i.property).preimage
              (continuous_snd.comp hφ)).measurableSet
        let Ct : List ℕ → Set (ℕ → ℕ) := fun t =>
          {p | pre p t.length = t} ∩ (fun p => (φ p).1) ⁻¹' Ω t
        have hCt : ∀ t, AnalyticSet (Ct t)ᶜ := fun t => by
          simp only [Ct, compl_inter]
          exact analytic_union
            ((isLocallyConstant_pre _).isClopen_fiber t).compl.isClosed.analyticSet
            ((hΩ t).preimage (continuous_fst.comp hφ))
        have hGC : G ⊆ ⋃ t, Ct t := by
          rintro p ⟨hps, hp⟩
          obtain ⟨i, hi1, hi2⟩ := mem_iUnion.1 hp
          by_contra hcon
          refine hRU i hi1 ⟨φ p, ⟨⟨p, hps, fun n => ?_, rfl⟩, hi2⟩, rfl⟩
          by_contra hn
          exact hcon (mem_iUnion.2 ⟨pre p n, by rw [mem_ofPred_eq, length_pre], hn⟩)
        obtain ⟨P, hP, hPC, hGP⟩ := reduction hGm.analyticSet Ct hCt hGC
        have hV : ∀ t, ∃ V : Set X, (fun p => (φ p).1) '' P t ⊆ V ∧ Disjoint (Ω t)ᶜ V ∧
            MeasurableSet V := fun t => by
          refine AnalyticSet.measurablySeparable
            ((hP t).analyticSet.image_of_continuous (continuous_fst.comp hφ)) (hΩ t)
            (disjoint_left.2 ?_)
          rintro _ ⟨p, hp, rfl⟩ h
          exact h (hPC t hp).2
        choose V hV1 hV2 hV3 using hV
        refine ⟨V, hV3, fun t x hx => by_contra fun h => disjoint_left.1 (hV2 t) h hx,
          fun x hx y hxy hcl => ?_⟩
        obtain ⟨i, hi1, hi2⟩ := mem_iUnion.1 (hZR (show (x, y) ∈ Prod.fst ⁻¹' Ws' s ∩ Bᶜ from
          ⟨hx, hxy⟩))
        obtain ⟨y', hy'i, p, hps, hpV, hp⟩ :=
          mem_closure_iff.1 hcl i.val (isOpen_of_mem_countableBasis i.property) hi2
        have hpG : p ∈ G := by
          refine ⟨hps, mem_iUnion.2 ⟨i, ?_, ?_⟩⟩
          · rw [mem_preimage, hp]
            exact hi1
          · rw [mem_preimage, hp]
            exact hy'i
        obtain ⟨t, ht⟩ := mem_iUnion.1 (hGP hpG)
        have h1 : pre p t.length = t := (hPC t ht).1
        have h2 : x ∈ V t := hV1 t ⟨p, ht, by simp [hp]⟩
        exact hpV t.length (by rwa [h1])
      choose V hV hVΩ hVB using refl
      let V' : Set (X × List ℕ) := {w | ∃ s, w.1 ∈ V s w.2}
      have hV' : ∀ t, MeasurableSet {x | (x, t) ∈ V'} := fun t => by
        have : {x | (x, t) ∈ V'} = ⋃ s, V s t := by
          ext x
          simp [V']
        rw [this]
        exact MeasurableSet.iUnion fun s => hV s t
      obtain ⟨𝓜, h𝓜c, h𝓜, h𝓜cov⟩ := ih η.val η.property hlt V' hV' fun x t ⟨s, hs⟩ => hVΩ s t hs
      let M : List ℕ → Set (X × Y) := fun s => φ '' ({p | pre p s.length = s} ∩
        (fun p => (φ p).1) ⁻¹' Ws' s ∩ ⋂ n, {p | ((φ p).1, pre p n) ∉ V'})
      refine ⟨𝓜 ∪ range M, h𝓜c.union (countable_range M), ?_, ?_⟩
      · rintro N (hN | ⟨s, rfl⟩)
        · exact h𝓜 N hN
        constructor
        · refine (MeasurableSet.analyticSet ?_).image_of_continuous hφ
          refine (((isLocallyConstant_pre _).isClopen_fiber s).isClosed.measurableSet.inter
            ((continuous_fst.comp hφ).measurable (hWs' s))).inter (MeasurableSet.iInter fun n => ?_)
          have : {p | ((φ p).1, pre p n) ∉ V'} =
              (⋃ t : List ℕ, {p | pre p n = t} ∩ (fun p => (φ p).1) ⁻¹' {x | (x, t) ∈ V'})ᶜ := by
            ext p
            simp only [mem_compl_iff, mem_iUnion, mem_inter_iff, mem_ofPred_eq, mem_preimage,
              not_exists, not_and]
            exact ⟨fun h t ht => ht ▸ h, fun h => h _ rfl⟩
          rw [this]
          exact (MeasurableSet.iUnion fun t =>
            ((isLocallyConstant_pre _).isClopen_fiber t).isClosed.measurableSet.inter
              ((continuous_fst.comp hφ).measurable (hV' t))).compl
        · intro x y hy
          by_contra hxy
          have hx : x ∈ Ws' s := by
            obtain ⟨_, p, ⟨⟨-, h⟩, -⟩, hp⟩ := closure_nonempty_iff.1 ⟨y, hy⟩
            simpa [hp] using h
          refine hVB s x hx y hxy (closure_mono ?_ hy)
          rintro y' ⟨p, ⟨⟨h1, -⟩, h2⟩, h3⟩
          refine ⟨p, h1, fun n hn => mem_iInter.1 h2 n ⟨s, ?_⟩, h3⟩
          simpa [h3] using hn
      · intro p n hp
        rw [sUnion_union]
        by_cases h : ∀ m, ((φ p).1, pre p m) ∉ V'
        · refine Or.inr (mem_sUnion.2 ⟨M (pre p n), mem_range_self _, p, ?_, rfl⟩)
          refine ⟨⟨?_, hp⟩, mem_iInter.2 h⟩
          rw [mem_ofPred_eq, length_pre]
        · push Not at h
          obtain ⟨m, hm⟩ := h
          exact Or.inl (h𝓜cov p m hm)
    choose 𝓜 h𝓜c h𝓜 h𝓜cov using main
    refine ⟨⋃ η, 𝓜 η, countable_iUnion h𝓜c, fun M hM => ?_, fun p n hp => ?_⟩
    · obtain ⟨η, hη⟩ := mem_iUnion.1 hM
      exact h𝓜 η M hη
    · obtain ⟨η, hη⟩ := mem_iUnion.1 (hWcov (pre p n) hp)
      obtain ⟨M, hM, h⟩ := mem_sUnion.1 (h𝓜cov η p n ⟨hη, hp⟩)
      exact mem_sUnion.2 ⟨M, mem_iUnion.2 ⟨η, hM⟩, h⟩

end Projection

/-- A Borel set with `Fσ` sections in a compact factor has a Borel projection. -/
private theorem measurableSet_proj {X Y : Type} [TopologicalSpace X] [PolishSpace X]
    [MeasurableSpace X] [BorelSpace X] [TopologicalSpace Y] [PolishSpace Y] [CompactSpace Y]
    [MetrizableSpace Y] [MeasurableSpace Y] [BorelSpace Y] (B : Set (X × Y)) (hB : MeasurableSet B)
    (hsec : ∀ x, ∃ F : ℕ → Set Y, (∀ n, IsClosed (F n)) ∧ {y | (x, y) ∈ B} = ⋃ n, F n) :
    MeasurableSet (Prod.fst '' B) := by
  rcases eq_empty_or_nonempty B with rfl | hne
  · simp
  obtain ⟨φ, hφ, hrange⟩ := exists_nat_range hB.analyticSet hne
  have hφB : ∀ p, φ p ∈ B := fun p => by
    rw [← hrange]
    exact mem_range_self _
  obtain ⟨α, hα, hb⟩ := stage_bounded B φ hB hφ hφB hsec
  obtain ⟨𝓜, h𝓜c, h𝓜, h𝓜cov⟩ := cov_of_stage B φ hB hφ α hα {w | w.2 = []}
    (fun s => by
      by_cases h : s = [] <;> simp [h])
    (fun x s h => by
      rw [show s = [] from h]
      exact hb x)
  have : Countable (countableBasis Y) := (countable_countableBasis Y).to_subtype
  have hC : ∀ M ∈ 𝓜, ∃ C : Set (X × Y), M ⊆ C ∧ C ⊆ B ∧ MeasurableSet (Prod.fst '' C) := by
    intro M hM
    obtain ⟨hMa, hMcl⟩ := h𝓜 M hM
    let U : countableBasis Y → Set X := fun i => (Prod.fst '' (M ∩ Prod.snd ⁻¹' i.val))ᶜ
    have hUan : ∀ i, AnalyticSet (U i)ᶜ := fun i => by
      simp only [U, compl_compl]
      refine AnalyticSet.image_of_continuous (analytic_inter hMa ?_) continuous_fst
      exact analytic_isOpen ((isOpen_of_mem_countableBasis i.property).preimage continuous_snd)
    obtain ⟨R, hR, hRU, hZR⟩ := reduction_prod hB.compl.analyticSet U (fun i => i.val) hUan
        (fun i => isOpen_of_mem_countableBasis i.property) (by
      rintro ⟨x, y⟩ hxy
      have hcl : y ∉ closure {y | (x, y) ∈ M} := fun h => hxy (hMcl x y h)
      rw [(isBasis_countableBasis Y).mem_closure_iff] at hcl
      push Not at hcl
      obtain ⟨o, ho, hyo, hemp⟩ := hcl
      refine mem_iUnion.2 ⟨⟨o, ho⟩, ?_, hyo⟩
      rintro ⟨⟨x', y'⟩, ⟨hxy', hy'⟩, rfl⟩
      have : y' ∈ o ∩ {y | (x', y) ∈ M} := ⟨hy', hxy'⟩
      rw [hemp] at this
      exact this)
    refine ⟨(⋃ i, R i ×ˢ i.val)ᶜ, fun w hw h => ?_, fun w hw => by_contra fun h => hw (hZR h), ?_⟩
    · obtain ⟨i, h1, h2⟩ := mem_iUnion.1 h
      exact hRU i h1 ⟨w, ⟨hw, h2⟩, rfl⟩
    have hproj : Prod.fst '' (⋃ i, R i ×ˢ (i.val : Set Y))ᶜ =
        ⋂ F : Finset (countableBasis Y),
          {x | (∀ i ∈ F, x ∈ R i) → ¬ (univ : Set Y) ⊆ ⋃ i ∈ F, i.val} := by
      ext x
      rw [mem_iInter]
      constructor
      · rintro ⟨⟨x, y⟩, h, rfl⟩ F hF hcov
        obtain ⟨i, hi, hy⟩ := mem_iUnion₂.1 (hcov (mem_univ y))
        exact h (mem_iUnion.2 ⟨i, hF i hi, hy⟩)
      · intro h
        by_contra hne
        have hcov : (univ : Set Y) ⊆ ⋃ i : {i // x ∈ R i}, i.val.val := by
          intro y _
          by_contra hy
          refine hne ⟨(x, y), fun hmem => ?_, rfl⟩
          obtain ⟨i, h1, h2⟩ := mem_iUnion.1 hmem
          exact hy (mem_iUnion.2 ⟨⟨i, h1⟩, h2⟩)
        obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _
          (fun i : {i // x ∈ R i} => isOpen_of_mem_countableBasis i.val.property) hcov
        classical
        refine h (t.image Subtype.val) (fun i hi => ?_) fun y hy => ?_
        · obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hi
          exact j.property
        · obtain ⟨i, hi, hy'⟩ := mem_iUnion₂.1 (ht hy)
          exact mem_iUnion₂.2 ⟨i.val, Finset.mem_image_of_mem _ hi, hy'⟩
    rw [hproj]
    refine MeasurableSet.iInter fun F => ?_
    by_cases hF : (univ : Set Y) ⊆ ⋃ i ∈ F, (i.val : Set Y)
    · have : {x | (∀ i ∈ F, x ∈ R i) → ¬ (univ : Set Y) ⊆ ⋃ i ∈ F, i.val} = (⋂ i ∈ F, R i)ᶜ := by
        ext x
        simp only [mem_ofPred_eq, mem_compl_iff, mem_iInter]
        exact ⟨fun h h' => h h' hF, fun h h' => absurd h' h⟩
      rw [this]
      exact (Finset.measurableSet_biInter F fun i _ => hR i).compl
    · have : {x | (∀ i ∈ F, x ∈ R i) → ¬ (univ : Set Y) ⊆ ⋃ i ∈ F, i.val} = univ :=
        eq_univ_of_forall fun _ _ => hF
      rw [this]
      exact MeasurableSet.univ
  choose! C hMC hCB hCm using hC
  have : Prod.fst '' B = ⋃ M ∈ 𝓜, Prod.fst '' C M := by
    refine Subset.antisymm ?_ (iUnion₂_subset fun M hM => image_mono (hCB M hM))
    rintro _ ⟨w, hw, rfl⟩
    rw [← hrange] at hw
    obtain ⟨p, rfl⟩ := hw
    obtain ⟨M, hM, h⟩ := mem_sUnion.1 (h𝓜cov p 0 (by simp [pre]))
    exact mem_iUnion₂.2 ⟨M, hM, φ p, hMC M hM h, rfl⟩
  rw [this]
  exact MeasurableSet.biUnion h𝓜c hCm

/-! ### The tree of parameters -/

private abbrev C := ℕ → Bool

private def xa (a : C) (n : ℕ) : ℕ := cond (a n) 0 1

private def code (a : C) (l : List ℕ) : ℕ := Encodable.encode ((pre (xa a) l.length).zip l)

private def good (a : C) (l : List ℕ) : Prop := a (code a l) = true

private def PA : Set C := {a | ∃ z : ℕ → ℕ, ∀ n, good a (pre z n)}

private theorem isClopen_good (l : List ℕ) : IsClopen {a : C | good a l} := by
  have h1 : Continuous fun a : C => code a l := by
    let F : (Fin l.length → Bool) → ℕ := fun u =>
      Encodable.encode ((List.ofFn fun i => cond (u i) 0 1).zip l)
    have : (fun a : C => code a l) = F ∘ fun a i => a i.val := rfl
    rw [this]
    exact continuous_of_discreteTopology.comp (continuous_pi fun i => continuous_apply _)
  have h2 : Continuous fun w : C × ℕ => w.1 w.2 :=
    continuous_prod_of_discrete_right.2 fun n => continuous_apply n
  have h3 : Continuous fun a : C => a (code a l) := h2.comp (continuous_id.prodMk h1)
  exact (isClopen_discrete {true}).preimage h3

private theorem tree_universal (g : (ℕ → ℕ) → ℕ → ℕ) (hg : Continuous g) :
    ∃ a : C, ∀ x, x ∈ range g ↔
      ∃ z : ℕ → ℕ, ∀ n, a (Encodable.encode ((pre x n).zip (pre z n))) = true := by
  classical
  refine ⟨fun m => decide (∃ (z : ℕ → ℕ) (n : ℕ),
    Encodable.encode ((pre (g z) n).zip (pre z n)) = m), fun x => ⟨?_, ?_⟩⟩
  · rintro ⟨z, rfl⟩
    exact ⟨z, fun n => decide_eq_true ⟨z, n, rfl⟩⟩
  rintro ⟨z, hz⟩
  have h : ∀ n, ∃ z' : ℕ → ℕ, pre (g z') n = pre x n ∧ pre z' n = pre z n := by
    intro n
    obtain ⟨z', m, hm⟩ := of_decide_eq_true (hz n)
    have h1 := congrArg List.unzip (Encodable.encode_injective hm)
    rw [List.unzip_zip (by simp [length_pre]), List.unzip_zip (by simp [length_pre]),
      Prod.mk.injEq] at h1
    have h2 : m = n := by simpa [length_pre] using congrArg List.length h1.2
    exact ⟨z', h2 ▸ h1.1, h2 ▸ h1.2⟩
  choose w hw1 hw2 using h
  have hw : Tendsto w atTop (𝓝 z) := by
    rw [tendsto_pi_nhds]
    intro i
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (pre_eq_iff _ _ _).1 (hw2 n) i hn
  have hgw : Tendsto (fun n => g (w n)) atTop (𝓝 x) := by
    rw [tendsto_pi_nhds]
    intro i
    refine tendsto_nhds_of_eventually_eq ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (pre_eq_iff _ _ _).1 (hw1 n) i hn
  exact ⟨z, tendsto_nhds_unique (hg.continuousAt.tendsto.comp hw) hgw⟩

private theorem not_measurableSet_PA : ¬ MeasurableSet PA := by
  intro h
  let δ : (ℕ → ℕ) → C := fun x n => decide (x n = 0)
  have hδ : Continuous δ := continuous_pi fun n =>
    (continuous_of_discreteTopology (f := fun m : ℕ => decide (m = 0))).comp (continuous_apply n)
  have hxa : ∀ a, δ (xa a) = a := fun a => by
    funext n
    cases h : a n <;> simp [δ, xa, h]
  let M : Set (ℕ → ℕ) := δ ⁻¹' PAᶜ
  have hM : AnalyticSet M := (hδ.measurable h.compl).analyticSet
  have hmem : ∀ a, xa a ∈ M ↔ a ∉ PA := fun a => by
    simp [M, hxa]
  rcases eq_empty_or_nonempty M with hM0 | hne
  · have : (fun _ => false : C) ∈ PA := by
      by_contra hn
      have := (hmem _).2 hn
      rwa [hM0] at this
    obtain ⟨z, hz⟩ := this
    exact Bool.false_ne_true (hz 0)
  obtain ⟨g, hg, hr⟩ := exists_nat_range hM hne
  obtain ⟨a, ha⟩ := tree_universal g hg
  have key : a ∈ PA ↔ a ∉ PA := by
    rw [← hmem, ← hr, ha]
    refine exists_congr fun z => forall_congr' fun n => ?_
    rw [good, code, length_pre]
  exact (iff_not_self key)

/-! ### Binary codes of branches -/

private def blk (l : List ℕ) : List Bool := l.flatMap fun k => List.replicate k false ++ [true]

private def bpre (w : C) (m : ℕ) : List Bool := List.ofFn fun i : Fin m => w i

private theorem length_bpre (w : C) (m : ℕ) : (bpre w m).length = m := by simp [bpre]

private theorem bpre_add (w : C) (m k : ℕ) :
    bpre w (m + k) = bpre w m ++ bpre (fun i => w (m + i)) k := by
  simp only [bpre, List.ofFn_add]
  rfl

private theorem blk_append (l l' : List ℕ) : blk (l ++ l') = blk l ++ blk l' :=
  List.flatMap_append

private theorem replicate_prefix (k k' : ℕ) (s s' : List Bool)
    (h : List.replicate k false ++ true :: s <+: List.replicate k' false ++ true :: s') :
    k = k' ∧ s <+: s' := by
  induction k generalizing k' with
  | zero =>
    cases k' with
    | zero => simpa using h
    | succ k' => simp [List.replicate_succ] at h
  | succ k ih =>
    cases k' with
    | zero => simp [List.replicate_succ] at h
    | succ k' =>
      simp only [List.replicate_succ, List.cons_append, List.cons_prefix_cons, true_and] at h
      obtain ⟨h1, h2⟩ := ih k' h
      exact ⟨by rw [h1], h2⟩

private theorem prefix_of_blk_prefix (l l' : List ℕ) (h : blk l <+: blk l') : l <+: l' := by
  induction l generalizing l' with
  | nil => exact List.nil_prefix
  | cons k l ih =>
    cases l' with
    | nil => simp [blk] at h
    | cons k' l' =>
      simp only [blk, List.flatMap_cons, List.append_assoc, List.singleton_append] at h
      obtain ⟨rfl, h2⟩ := replicate_prefix _ _ _ _ h
      exact List.cons_prefix_cons.2 ⟨rfl, ih l' h2⟩

private def Estar (a w : C) : Prop := ∀ l, bpre w (blk l).length = blk l → good a l

private def Inf (w : C) : Prop := ∀ n, ∃ m, n ≤ m ∧ w m = true

private theorem le_length_blk (l : List ℕ) : l.length ≤ (blk l).length := by
  induction l with
  | nil => simp
  | cons k l ih =>
    simp only [blk, List.flatMap_cons, List.length_append, List.length_cons] at ih ⊢
    omega

private theorem exists_branch_iff (a : C) : (∃ w, Estar a w ∧ Inf w) ↔ a ∈ PA := by
  constructor
  · rintro ⟨w, hw, hinf⟩
    have step : ∀ l : {l : List ℕ // bpre w (blk l).length = blk l},
        ∃ k, bpre w (blk (l.val ++ [k])).length = blk (l.val ++ [k]) := by
      rintro ⟨l, hl⟩
      classical
      have hex : ∃ k, w ((blk l).length + k) = true := by
        obtain ⟨m, hm, h⟩ := hinf (blk l).length
        exact ⟨m - (blk l).length, by rwa [Nat.add_sub_cancel' hm]⟩
      refine ⟨Nat.find hex, ?_⟩
      have h1 : blk (l ++ [Nat.find hex]) =
          blk l ++ (List.replicate (Nat.find hex) false ++ [true]) := by
        rw [blk_append]
        simp [blk]
      rw [h1, List.length_append, bpre_add, hl]
      congr 1
      rw [List.length_append, List.length_replicate, List.length_singleton, bpre_add]
      congr 1
      · refine List.eq_replicate_iff.2 ⟨length_bpre _ _, fun b hb => ?_⟩
        obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hb
        exact Bool.eq_false_iff.2 (Nat.find_min hex i.isLt)
      · simp [bpre, Nat.find_spec hex]
    choose k hk using step
    let L : ℕ → {l : List ℕ // bpre w (blk l).length = blk l} := fun n =>
      Nat.rec ⟨[], by simp [blk, bpre]⟩ (fun _ l => ⟨l.val ++ [k l], hk l⟩) n
    let z : ℕ → ℕ := fun n => k (L n)
    have hz : ∀ n, (L n).val = pre z n := fun n => by
      induction n with
      | zero => rfl
      | succ n ih =>
        have : pre z (n + 1) = pre z n ++ [z n] := by
          simp only [pre, List.ofFn_succ', List.concat_eq_append]
          rfl
        rw [this, ← ih]
    exact ⟨z, fun n => hz n ▸ hw _ (L n).property⟩
  · rintro ⟨z, hz⟩
    have hmono : ∀ n m, n ≤ m → blk (pre z n) <+: blk (pre z m) := fun n m hnm => by
      have : pre z n <+: pre z m := by
        obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hnm
        simp only [pre, List.ofFn_add]
        exact List.prefix_append _ _
      obtain ⟨t, ht⟩ := this
      rw [← ht, blk_append]
      exact List.prefix_append _ _
    have hlen : ∀ n, n ≤ (blk (pre z n)).length := fun n =>
      (length_pre z n).symm.le.trans (le_length_blk _)
    let w : C := fun i => (blk (pre z (i + 1))).getD i false
    have hw : ∀ n i (hi : i < (blk (pre z n)).length), w i = (blk (pre z n))[i] := by
      intro n i hi
      have hi' : i < (blk (pre z (i + 1))).length := Nat.lt_of_succ_le (hlen (i + 1))
      simp only [w, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi', Option.getD_some]
      rw [(hmono _ _ (le_max_left (i + 1) n)).getElem hi',
        (hmono _ _ (le_max_right (i + 1) n)).getElem hi]
    have hpre : ∀ n, bpre w (blk (pre z n)).length = blk (pre z n) := fun n => by
      refine List.ext_getElem (length_bpre _ _) fun i h1 h2 => ?_
      simp only [bpre, List.getElem_ofFn]
      exact hw n i h2
    refine ⟨w, fun l hl => ?_, fun n => ?_⟩
    · have h1 : blk l <+: blk (pre z (blk l).length) := by
        have h2 := hpre (blk l).length
        have h3 : blk l <+: bpre w (blk (pre z (blk l).length)).length := by
          conv_lhs => rw [← hl]
          obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le (hlen (blk l).length)
          rw [hd, bpre_add]
          exact List.prefix_append _ _
        rwa [h2] at h3
      have h4 := List.prefix_iff_eq_take.1 (prefix_of_blk_prefix _ _ h1)
      have h5 : l.length ≤ (blk l).length := le_length_blk l
      have h6 : l = pre z l.length := by
        conv_lhs => rw [h4]
        refine List.ext_getElem (by simp [length_pre, h5]) fun i h7 h8 => ?_
        simp [pre]
      rw [h6]
      exact hz _
    · have h1 : blk (pre z (n + 1)) = blk (pre z n) ++ (List.replicate (z n) false ++ [true]) := by
        have : pre z (n + 1) = pre z n ++ [z n] := by
          simp only [pre, List.ofFn_succ', List.concat_eq_append]
          rfl
        rw [this, blk_append]
        simp [blk]
      refine ⟨(blk (pre z n)).length + z n, le_trans (hlen n) (Nat.le_add_right _ _), ?_⟩
      have h2 : (blk (pre z n)).length + z n < (blk (pre z (n + 1))).length := by
        rw [h1]
        simp
      rw [hw (n + 1) _ h2]
      simp only [h1]
      rw [List.getElem_append_right (Nat.le_add_right _ _),
        List.getElem_append_right (by simp)]
      simp

private theorem countable_not_inf : {w : C | ¬ Inf w}.Countable := by
  refine (countable_range fun l : List Bool => fun i => l.getD i false).mono fun w hw => ?_
  simp only [Inf, mem_ofPred_eq, not_forall, not_exists, not_and] at hw
  obtain ⟨N, hN⟩ := hw
  refine ⟨bpre w N, funext fun i => ?_⟩
  by_cases hi : i < N
  · have hi' : i < (bpre w N).length := by rwa [length_bpre]
    simp only [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi', Option.getD_some]
    simp [bpre]
  · dsimp only
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by rw [length_bpre]; omega),
      Option.getD_none]
    exact (Bool.eq_false_iff.2 (hN i (by omega))).symm

/-! ### The compactum -/

private noncomputable def h (w : C) : ℝ := Cardinal.cantorFunction (1 / 3) w

private theorem continuous_h : Continuous h := by
  refine continuous_tsum (u := fun n => (1 / 3 : ℝ) ^ n) (fun n => ?_)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)) (fun n w => ?_)
  · exact (continuous_of_discreteTopology (f := fun b : Bool => cond b ((1 / 3 : ℝ) ^ n) 0)).comp
      (continuous_apply n)
  · unfold Cardinal.cantorFunctionAux
    cases w n <;> simp

private theorem injective_h : Injective h :=
  Cardinal.cantorFunction_injective (by norm_num) (by norm_num)

private theorem exists_thresholds : ∃ q : ℕ → ℝ, (∀ i, q i ∉ range h) ∧ DenseRange q := by
  have hemb : IsEmbedding h := (continuous_h.isClosedEmbedding injective_h).isEmbedding
  have htd : IsTotallyDisconnected (range h) := hemb.isTotallyDisconnected_range.2 inferInstance
  have hd : Dense (range h)ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    refine eq_empty_of_forall_notMem fun t ht => ?_
    obtain ⟨u, v, htv, huv⟩ := mem_nhds_iff_exists_Ioo_subset.1 (mem_interior_iff_mem_nhds.1 ht)
    have hsub := htd (Ioo u v) huv isPreconnected_Ioo
    obtain ⟨t', ht1, ht2⟩ := exists_between htv.2
    exact ht1.ne (hsub htv ⟨htv.1.trans ht1, ht2⟩)
  obtain ⟨t, hts, htc, htd'⟩ := hd.exists_countable_dense_subset
  obtain ⟨q, rfl⟩ := htc.exists_eq_range htd'.nonempty
  exact ⟨q, fun i => hts (mem_range_self i), htd'⟩

private noncomputable def q : ℕ → ℝ := Classical.choose exists_thresholds

private theorem q_notMem (i : ℕ) : q i ∉ range h := (Classical.choose_spec exists_thresholds).1 i

private theorem q_dense : DenseRange q := (Classical.choose_spec exists_thresholds).2

private theorem exists_q_between {u v : ℝ} (huv : u < v) : ∃ i, u < q i ∧ q i < v := by
  obtain ⟨i, hi⟩ := q_dense.exists_mem_open isOpen_Ioo (nonempty_Ioo.2 huv)
  exact ⟨i, hi⟩

private abbrev Es := {e : C × C // Estar e.1 e.2}

private theorem isClosed_Estar : IsClosed {e : C × C | Estar e.1 e.2} := by
  have : {e : C × C | Estar e.1 e.2} =
      ⋂ l, {e : C × C | bpre e.2 (blk l).length = blk l}ᶜ ∪ Prod.fst ⁻¹' {a | good a l} := by
    ext e
    simp only [Estar, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, mem_preimage,
      imp_iff_not_or]
  rw [this]
  refine isClosed_iInter fun l => IsClosed.union ?_
    ((isClopen_good l).isClosed.preimage continuous_fst)
  have hc : Continuous fun e : C × C => fun i : Fin (blk l).length => e.2 i :=
    continuous_pi fun i => (continuous_apply _).comp continuous_snd
  have : {e : C × C | bpre e.2 (blk l).length = blk l}ᶜ =
      (fun e : C × C => fun i : Fin (blk l).length => e.2 i) ⁻¹' {u | List.ofFn u ≠ blk l} := rfl
  rw [this]
  exact (isClosed_discrete _).preimage hc

private instance : CompactSpace Es := isCompact_iff_compactSpace.1 isClosed_Estar.isCompact

private abbrev Ep := {e : Es // Inf e.val.2}

private instance : PolishSpace Es := isClosed_Estar.polishSpace

private instance : PolishSpace Ep := by
  refine IsGδ.polishSpace (s := {e : Es | Inf e.val.2}) ?_
  have : {e : Es | Inf e.val.2} = ⋂ n, ⋃ m, ⋃ (_ : n ≤ m), {e : Es | e.val.2 m = true} := by
    ext e
    simp [Inf]
  rw [this]
  refine IsGδ.iInter_of_isOpen fun n => isOpen_iUnion fun m => isOpen_iUnion fun _ => ?_
  exact (isOpen_coord m true).preimage (continuous_snd.comp continuous_subtypeVal)

private abbrev D := Σ n : ℕ, (Fin n → Bool) × Fin (n + 1)

private abbrev Js := ℕ ⊕ D ⊕ Es

private abbrev J := ℕ ⊕ D ⊕ Ep

private noncomputable def v (d : D) : Js → Bool
  | .inl k => if hk : k < d.1 then d.2.1 ⟨k, hk⟩ else false
  | .inr (.inl d') => decide (d' = d)
  | .inr (.inr e) =>
    decide ((∀ i : Fin d.1, d.2.1 i = e.val.1 i) ∧ q d.2.2 < h e.val.2)

private noncomputable def Kst : Set (Js → Bool) := closure (range v)

private def ρ (x : Js → Bool) : J → Bool := x ∘ Sum.map id (Sum.map id Subtype.val)

private theorem continuous_rho : Continuous ρ := continuous_pi fun _ => continuous_apply _

private abbrev K := ↥(ρ '' Kst)

private instance : CompactSpace Kst := isCompact_iff_compactSpace.1 isClosed_closure.isCompact

private instance : CompactSpace K :=
  isCompact_iff_compactSpace.1 (isClosed_closure.isCompact.image continuous_rho)

private noncomputable def vk (d : D) : Kst := ⟨v d, subset_closure (mem_range_self d)⟩

private noncomputable def mD (d : D) : K := ⟨ρ (v d), mem_image_of_mem _ (vk d).property⟩

private theorem denseRange_vk : DenseRange vk := by
  intro x
  rw [closure_subtype, ← range_comp]
  exact x.property

private def πK (x : Kst) : K := ⟨ρ x.val, mem_image_of_mem _ x.property⟩

private theorem continuous_πK : Continuous πK :=
  (continuous_rho.comp continuous_subtypeVal).subtype_mk _

private theorem surjective_πK : Surjective πK := by
  rintro ⟨_, x, hx, rfl⟩
  exact ⟨⟨x, hx⟩, rfl⟩

private theorem denseRange_mD : DenseRange mD :=
  surjective_πK.denseRange.comp denseRange_vk continuous_πK

/-! ### The unmarked points -/

private noncomputable def pt (b : C) (U : ℝ → Prop) : Js → Bool
  | .inl k => b k
  | .inr (.inl _) => false
  | .inr (.inr e) => open scoped Classical in decide (e.val.1 = b ∧ U (h e.val.2))

private def mk (b : C) (n i : ℕ) : D := ⟨n, fun k => b k, ⟨min i n, by omega⟩⟩

private theorem tendsto_mk (b : C) (i : ℕ → ℕ) (U : ℝ → Prop)
    (hU : ∀ w, ∀ᶠ n in atTop, (q (min (i n) n) < h w ↔ U (h w))) :
    Tendsto (fun n => v (mk b n (i n))) atTop (𝓝 (pt b U)) := by
  classical
  rw [tendsto_pi_nhds]
  rintro (k | d | e) <;> refine tendsto_nhds_of_eventually_eq ?_
  · filter_upwards [eventually_gt_atTop k] with n hn
    simp [v, pt, mk, hn]
  · filter_upwards [eventually_gt_atTop d.1] with n hn
    simp only [v, pt, decide_eq_false_iff_not]
    rintro rfl
    exact lt_irrefl _ hn
  · by_cases he : e.val.1 = b
    · filter_upwards [hU e.val.2] with n hn
      simp only [v, pt, mk, he, true_and, decide_eq_decide]
      exact ⟨fun h => hn.1 h.2, fun h => ⟨fun _ => trivial, hn.2 h⟩⟩
    · obtain ⟨k, hk⟩ := Function.ne_iff.1 he
      filter_upwards [eventually_gt_atTop k] with n hn
      simp only [v, pt, mk, he, false_and, decide_false]
      exact decide_eq_false fun h' => hk (h'.1 ⟨k, hn⟩).symm

private theorem exists_seq_ge (s : ℝ) : ∃ i : ℕ → ℕ, ∀ w,
    ∀ᶠ n in atTop, (q (min (i n) n) < h w ↔ s ≤ h w) := by
  classical
  let F : ℕ → Finset ℕ := fun n => (Finset.range (n + 1)).filter fun j => q j < s
  have hex : ∀ n, ∃ i, (F n).Nonempty → i ∈ F n ∧ ∀ j ∈ F n, q j ≤ q i := fun n => by
    by_cases hn : (F n).Nonempty
    · obtain ⟨i, hi, hmax⟩ := (F n).exists_max_image q hn
      exact ⟨i, fun _ => ⟨hi, hmax⟩⟩
    · exact ⟨0, fun h => absurd h hn⟩
  choose i hi using hex
  refine ⟨i, fun w => ?_⟩
  have key : ∀ t < s, ∀ᶠ n in atTop, t < q (min (i n) n) ∧ q (min (i n) n) < s := by
    intro t ht
    obtain ⟨j, hj1, hj2⟩ := exists_q_between ht
    filter_upwards [eventually_ge_atTop j] with n hn
    have hjF : j ∈ F n := Finset.mem_filter.2 ⟨Finset.mem_range.2 (by omega), hj2⟩
    obtain ⟨h1, h2⟩ := hi n ⟨j, hjF⟩
    obtain ⟨h3, h4⟩ := Finset.mem_filter.1 h1
    rw [Finset.mem_range] at h3
    rw [min_eq_left (by omega : i n ≤ n)]
    exact ⟨hj1.trans_le (h2 j hjF), h4⟩
  by_cases hw : s ≤ h w
  · filter_upwards [key (s - 1) (by linarith)] with n hn
    exact iff_of_true (hn.2.trans_le hw) hw
  · filter_upwards [key (h w) (not_le.1 hw)] with n hn
    exact iff_of_false (not_lt.2 hn.1.le) hw

private theorem exists_seq_gt (s : ℝ) : ∃ i : ℕ → ℕ, ∀ w,
    ∀ᶠ n in atTop, (q (min (i n) n) < h w ↔ s < h w) := by
  classical
  let F : ℕ → Finset ℕ := fun n => (Finset.range (n + 1)).filter fun j => s < q j
  have hex : ∀ n, ∃ i, (F n).Nonempty → i ∈ F n ∧ ∀ j ∈ F n, q i ≤ q j := fun n => by
    by_cases hn : (F n).Nonempty
    · obtain ⟨i, hi, hmin⟩ := (F n).exists_min_image q hn
      exact ⟨i, fun _ => ⟨hi, hmin⟩⟩
    · exact ⟨0, fun h => absurd h hn⟩
  choose i hi using hex
  refine ⟨i, fun w => ?_⟩
  have key : ∀ t, s < t → ∀ᶠ n in atTop, s < q (min (i n) n) ∧ q (min (i n) n) < t := by
    intro t ht
    obtain ⟨j, hj1, hj2⟩ := exists_q_between ht
    filter_upwards [eventually_ge_atTop j] with n hn
    have hjF : j ∈ F n := Finset.mem_filter.2 ⟨Finset.mem_range.2 (by omega), hj1⟩
    obtain ⟨h1, h2⟩ := hi n ⟨j, hjF⟩
    obtain ⟨h3, h4⟩ := Finset.mem_filter.1 h1
    rw [Finset.mem_range] at h3
    rw [min_eq_left (by omega : i n ≤ n)]
    exact ⟨h4, (h2 j hjF).trans_lt hj2⟩
  by_cases hw : s < h w
  · filter_upwards [key (h w) hw] with n hn
    exact iff_of_true hn.2 hw
  · filter_upwards [key (s + 1) (by linarith)] with n hn
    exact iff_of_false (not_lt.2 ((not_lt.1 hw).trans hn.1.le)) hw

private theorem pt_ge_mem (b : C) (s : ℝ) : pt b (s ≤ ·) ∈ Kst := by
  obtain ⟨i, hi⟩ := exists_seq_ge s
  exact mem_closure_of_tendsto (tendsto_mk b i _ hi)
    (Eventually.of_forall fun _ => mem_range_self _)

private theorem pt_gt_mem (b : C) (s : ℝ) : pt b (s < ·) ∈ Kst := by
  obtain ⟨i, hi⟩ := exists_seq_gt s
  exact mem_closure_of_tendsto (tendsto_mk b i _ hi)
    (Eventually.of_forall fun _ => mem_range_self _)

private noncomputable def xge (b : C) (s : ℝ) : Kst := ⟨_, pt_ge_mem b s⟩

private noncomputable def xgt (b : C) (s : ℝ) : Kst := ⟨_, pt_gt_mem b s⟩

private theorem eq_vk_of_marked (x : Kst) (d : D) (hx : x.val (.inr (.inl d)) = true) :
    x = vk d := by
  refine Subtype.ext ?_
  have h1 : x.val ∈ closure ({y : Js → Bool | y (.inr (.inl d)) = true} ∩ range v) :=
    (isOpen_coord _ true).inter_closure ⟨hx, x.property⟩
  have h2 : {y : Js → Bool | y (.inr (.inl d)) = true} ∩ range v ⊆ {v d} := by
    rintro _ ⟨h3, d', rfl⟩
    have : d = d' := of_decide_eq_true h3
    rw [this]
    rfl
  have := closure_mono h2 h1
  rwa [closure_singleton] at this

private theorem slice_of_unmarked (x : Kst) (hx : ∀ d, x.val (.inr (.inl d)) = false)
    (e : Es) (he : x.val (.inr (.inr e)) = true) : e.val.1 = fun k => x.val (.inl k) := by
  funext N
  let F : Set D := {d | d.1 ≤ N}
  have hF : F.Finite := by
    have : F ⊆ (fun w : Σ n : Fin (N + 1), (Fin n.val → Bool) × Fin (n.val + 1) =>
        (⟨w.1.val, w.2⟩ : D)) '' univ := by
      rintro ⟨n, w⟩ hn
      exact ⟨⟨⟨n, Nat.lt_succ_of_le hn⟩, w⟩, mem_univ _, rfl⟩
    exact (finite_univ.image _).subset this
  let O : Set (Js → Bool) := {y | y (.inl N) = x.val (.inl N)} ∩
    {y | y (.inr (.inr e)) = true} ∩ ⋂ d ∈ F, {y | y (.inr (.inl d)) = false}
  have hO : IsOpen O := by
    refine (IsOpen.inter ?_ ?_).inter (hF.isOpen_biInter fun d _ => ?_)
    · exact isOpen_coord _ _
    · exact isOpen_coord _ _
    · exact isOpen_coord _ _
  have hxO : x.val ∈ O := ⟨⟨rfl, he⟩, mem_iInter₂.2 fun d _ => hx d⟩
  obtain ⟨_, ⟨⟨h1, h2⟩, h3⟩, d, rfl⟩ := mem_closure_iff.1 x.property O hO hxO
  have hd : N < d.1 := by
    by_contra hc
    have : v d (.inr (.inl d)) = false := mem_iInter₂.1 h3 d (not_lt.1 hc)
    simp [v] at this
  have h4 : d.2.1 ⟨N, hd⟩ = x.val (.inl N) := by simpa [v, hd] using h1
  have h5 := (of_decide_eq_true h2 : _ ∧ _).1 ⟨N, hd⟩
  exact h5.symm.trans h4

private theorem mono_of_mem (x : Kst) (e e' : Es) (h1 : e.val.1 = e'.val.1)
    (h2 : h e.val.2 ≤ h e'.val.2) (he : x.val (.inr (.inr e)) = true) :
    x.val (.inr (.inr e')) = true := by
  have hc : IsClosed {y : Js → Bool | y (.inr (.inr e)) = true → y (.inr (.inr e')) = true} := by
    have hc2 : Continuous fun y : Js → Bool => (y (.inr (.inr e)), y (.inr (.inr e'))) :=
      (continuous_apply _).prodMk (continuous_apply _)
    exact (isClosed_discrete {w : Bool × Bool | w.1 = true → w.2 = true}).preimage hc2
  have : Kst ⊆ {y : Js → Bool | y (.inr (.inr e)) = true → y (.inr (.inr e')) = true} := by
    refine closure_minimal ?_ hc
    rintro _ ⟨d, rfl⟩ hd
    obtain ⟨h3, h4⟩ := (of_decide_eq_true hd : _ ∧ _)
    exact decide_eq_true ⟨fun i => h1 ▸ h3 i, h4.trans_le h2⟩
  exact this x.property he

/-- The set of values of `h` above the parameter `b`. -/
private noncomputable def Kb (b : C) : Set ℝ := h '' {w | Estar b w}

private theorem isCompact_Kb (b : C) : IsCompact (Kb b) := by
  have : IsClosed {w : C | Estar b w} :=
    isClosed_Estar.preimage (continuous_const.prodMk continuous_id : Continuous fun w => (b, w))
  exact this.isCompact.image continuous_h

private def up (b : C) (x : Kst) : Set ℝ :=
  {t | ∃ e : Es, e.val.1 = b ∧ x.val (.inr (.inr e)) = true ∧ h e.val.2 = t}

private theorem up_subset (b : C) (x : Kst) : up b x ⊆ Kb b := by
  rintro _ ⟨e, rfl, -, rfl⟩
  exact ⟨_, e.property, rfl⟩

private theorem mem_up (x : Kst) (e : Es) :
    x.val (.inr (.inr e)) = true ↔ h e.val.2 ∈ up e.val.1 x := by
  refine ⟨fun he => ⟨e, rfl, he, rfl⟩, fun ⟨e', h1, h2, h3⟩ => ?_⟩
  exact mono_of_mem x e' e h1 h3.le h2

private theorem up_upper (b : C) (x : Kst) {s t : ℝ} (hs : s ∈ up b x) (ht : t ∈ Kb b)
    (hst : s ≤ t) : t ∈ up b x := by
  obtain ⟨e, rfl, he, rfl⟩ := hs
  obtain ⟨w, hw, rfl⟩ := ht
  let e' : Es := ⟨(e.val.1, w), hw⟩
  exact ⟨e', rfl, mono_of_mem x e e' rfl hst he, rfl⟩

private theorem eq_of_up (x y : Kst) (b : C) (hx : ∀ d, x.val (.inr (.inl d)) = false)
    (hy : ∀ d, y.val (.inr (.inl d)) = false) (hxb : (fun k => x.val (.inl k)) = b)
    (hyb : (fun k => y.val (.inl k)) = b) (hu : up b x = up b y) : x = y := by
  refine Subtype.ext (funext fun j => ?_)
  rcases j with k | d | e
  · exact (congrFun hxb k).trans (congrFun hyb k).symm
  · rw [hx, hy]
  · by_cases he : e.val.1 = b
    · rw [Bool.eq_iff_iff, mem_up, mem_up, he, hu]
    · rw [Bool.eq_false_iff.2 fun h => he ((slice_of_unmarked x hx e h).trans hxb),
        Bool.eq_false_iff.2 fun h => he ((slice_of_unmarked y hy e h).trans hyb)]

private theorem eq_xge (x : Kst) (b : C) (hx : ∀ d, x.val (.inr (.inl d)) = false)
    (hxb : (fun k => x.val (.inl k)) = b) (s : ℝ) (hu : ∀ t ∈ Kb b, t ∈ up b x ↔ s ≤ t) :
    x = xge b s := by
  refine Subtype.ext (funext fun j => ?_)
  rcases j with k | d | e
  · exact congrFun hxb k
  · exact hx d
  · by_cases he : e.val.1 = b
    · have : h e.val.2 ∈ Kb b := ⟨e.val.2, he ▸ e.property, rfl⟩
      rw [Bool.eq_iff_iff, mem_up, he, hu _ this]
      simp [xge, pt, he]
    · rw [Bool.eq_false_iff.2 fun h => he ((slice_of_unmarked x hx e h).trans hxb)]
      simp [xge, pt, he]

private theorem eq_xgt (x : Kst) (b : C) (hx : ∀ d, x.val (.inr (.inl d)) = false)
    (hxb : (fun k => x.val (.inl k)) = b) (s : ℝ) (hu : ∀ t ∈ Kb b, t ∈ up b x ↔ s < t) :
    x = xgt b s := by
  refine Subtype.ext (funext fun j => ?_)
  rcases j with k | d | e
  · exact congrFun hxb k
  · exact hx d
  · by_cases he : e.val.1 = b
    · have : h e.val.2 ∈ Kb b := ⟨e.val.2, he ▸ e.property, rfl⟩
      rw [Bool.eq_iff_iff, mem_up, he, hu _ this]
      simp [xgt, pt, he]
    · rw [Bool.eq_false_iff.2 fun h => he ((slice_of_unmarked x hx e h).trans hxb)]
      simp [xgt, pt, he]

/-! ### Functions on the large compactum which factor through the small one -/

/-- Equality of the two sides of every deleted cut. -/
private def Cuts (f : C(Kst, ℝ)) : Prop :=
  ∀ b w, Estar b w → ¬ Inf w → f (xge b (h w)) = f (xgt b (h w))

private theorem tendsto_left (f : C(Kst, ℝ)) (b : C) (t : ℝ) :
    Tendsto (fun s => f (xge b s)) (𝓝[≤] t) (𝓝 (f (xge b t))) := by
  refine (f.continuous.tendsto _).comp (tendsto_subtype_rng.2 (tendsto_pi_nhds.2 ?_))
  rintro (k | d | e) <;> refine tendsto_nhds_of_eventually_eq ?_
  · exact Eventually.of_forall fun _ => rfl
  · exact Eventually.of_forall fun _ => rfl
  · simp only [xge, pt, decide_eq_decide]
    by_cases ht : t ≤ h e.val.2
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact and_congr_right fun _ => iff_of_true (le_trans hs ht) ht
    · filter_upwards [mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds (not_le.1 ht))] with s hs
      exact and_congr_right fun _ => iff_of_false (not_le.2 hs) ht

private theorem tendsto_right (f : C(Kst, ℝ)) (b : C) (t : ℝ) :
    Tendsto (fun s => f (xge b s)) (𝓝[>] t) (𝓝 (f (xgt b t))) := by
  refine (f.continuous.tendsto _).comp (tendsto_subtype_rng.2 (tendsto_pi_nhds.2 ?_))
  rintro (k | d | e) <;> refine tendsto_nhds_of_eventually_eq ?_
  · exact Eventually.of_forall fun _ => rfl
  · exact Eventually.of_forall fun _ => rfl
  · simp only [xge, xgt, pt, decide_eq_decide]
    by_cases ht : t < h e.val.2
    · filter_upwards [mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds ht)] with s hs
      exact and_congr_right fun _ => iff_of_true (le_of_lt hs) ht
    · filter_upwards [self_mem_nhdsWithin] with s hs
      exact and_congr_right fun _ => iff_of_false (not_le.2 ((not_lt.1 ht).trans_lt hs)) ht

private theorem gap (f : C(Kst, ℝ)) (hf : Cuts f) (b : C) (s t : ℝ) (hst : s ≤ t)
    (hK : ∀ τ ∈ Kb b, s < τ → τ < t → ∃ w, Estar b w ∧ ¬ Inf w ∧ h w = τ)
    (ht : s = t → f (xge b t) = f (xgt b t)) : f (xgt b s) = f (xge b t) := by
  classical
  rcases eq_or_lt_of_le hst with rfl | hlt
  · exact (ht rfl).symm
  have hcut : ∀ τ, s < τ → τ < t → f (xge b τ) = f (xgt b τ) := by
    intro τ h1 h2
    by_cases hτ : τ ∈ Kb b
    · obtain ⟨w, hw, hwi, rfl⟩ := hK τ hτ h1 h2
      exact hf b w hw hwi
    · have : xge b τ = xgt b τ := by
        refine Subtype.ext (funext fun j => ?_)
        rcases j with k | d | e
        · rfl
        · rfl
        · simp only [xge, xgt, pt, decide_eq_decide]
          refine and_congr_right fun he => ?_
          refine ⟨fun h1 => lt_of_le_of_ne h1 fun h2 => hτ ?_, le_of_lt⟩
          exact ⟨e.val.2, he ▸ e.property, h2.symm⟩
      rw [this]
  let Φ : ℝ → ℝ := fun τ => if τ ≤ s then f (xgt b s) else f (xge b τ)
  have hΦs : Φ s = f (xgt b s) := ite_eq_left le_rfl
  have hΦ : ∀ τ, s < τ → Φ τ = f (xge b τ) := fun τ hτ => ite_eq_right (not_le.2 hτ)
  have hcont : ContinuousOn Φ (Icc s t) := by
    intro τ hτ
    rcases eq_or_lt_of_le hτ.1 with rfl | h1
    · refine ContinuousWithinAt.mono ?_ (Icc_subset_Ici_self)
      refine continuousWithinAt_Ioi_iff_Ici.1 ?_
      rw [ContinuousWithinAt, hΦs]
      refine (tendsto_right f b s).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with σ hσ
      exact (hΦ σ hσ).symm
    have hleft : ContinuousWithinAt Φ (Iic τ) τ := by
      rw [ContinuousWithinAt, hΦ τ h1]
      refine (tendsto_left f b τ).congr' ?_
      filter_upwards [mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds h1)] with σ hσ
      exact (hΦ σ hσ).symm
    rcases eq_or_lt_of_le hτ.2 with rfl | h2
    · exact hleft.mono Icc_subset_Iic_self
    have hright : ContinuousWithinAt Φ (Ioi τ) τ := by
      rw [ContinuousWithinAt, hΦ τ h1, hcut τ h1 h2]
      refine (tendsto_right f b τ).congr' ?_
      filter_upwards [self_mem_nhdsWithin] with σ hσ
      exact (hΦ σ (h1.trans hσ)).symm
    exact (continuousAt_iff_continuous_left_right.2
      ⟨hleft, continuousWithinAt_Ioi_iff_Ici.1 hright⟩).continuousWithinAt
  let T : Set ℝ := Kb b ∩ Ioo s t
  have hT : T.Countable := by
    refine (countable_not_inf.image h).mono fun τ hτ => ?_
    obtain ⟨w, -, hwi, hw⟩ := hK τ hτ.1 hτ.2.1 hτ.2.2
    exact ⟨w, hwi, hw⟩
  have himg : Φ '' Icc s t ⊆ Φ '' (T ∪ {s, t}) := by
    rintro _ ⟨τ, hτ, rfl⟩
    by_cases hτT : τ ∈ T ∪ {s, t}
    · exact mem_image_of_mem _ hτT
    simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at hτT
    obtain ⟨hτK, hτs, hτt⟩ := hτT
    have h1 : s < τ := lt_of_le_of_ne hτ.1 (Ne.symm hτs)
    have h2 : τ < t := lt_of_le_of_ne hτ.2 hτt
    have hτb : τ ∉ Kb b := fun h => hτK ⟨h, h1, h2⟩
    let S : Set ℝ := insert s (Kb b ∩ Icc s τ)
    have hS : IsCompact S := ((isCompact_Kb b).inter_right isClosed_Icc).insert s
    have huS : sSup S ∈ S := hS.sSup_mem (insert_nonempty _ _)
    have hsu : s ≤ sSup S := le_csSup hS.bddAbove (mem_insert _ _)
    have huτ : sSup S < τ := by
      rcases huS with h | ⟨h3, h4⟩
      · rw [h]
        exact h1
      · exact lt_of_le_of_ne h4.2 fun h => hτb (h ▸ h3)
    have hconst : ∀ σ ∈ Ioc (sSup S) τ, f (xge b σ) = f (xge b τ) := by
      intro σ hσ
      congr 1
      refine Subtype.ext (funext fun j => ?_)
      rcases j with k | d | e
      · rfl
      · rfl
      · simp only [xge, pt, decide_eq_decide]
        refine and_congr_right fun he => ⟨fun h3 => ?_, fun h3 => hσ.2.trans h3⟩
        by_contra h4
        have h5 : h e.val.2 ∈ S := mem_insert_of_mem _ ⟨⟨e.val.2, he ▸ e.property, rfl⟩,
          (hsu.trans_lt hσ.1).le.trans h3, (not_le.1 h4).le⟩
        exact absurd (le_csSup hS.bddAbove h5) (not_le.2 (hσ.1.trans_le h3))
    have hlim : f (xgt b (sSup S)) = f (xge b τ) := by
      refine tendsto_nhds_unique (tendsto_right f b (sSup S)) (tendsto_const_nhds.congr' ?_)
      filter_upwards [Ioc_mem_nhdsGT huτ] with σ hσ
      exact (hconst σ hσ).symm
    rw [hΦ τ h1, ← hlim]
    rcases eq_or_lt_of_le hsu with h3 | h3
    · exact ⟨s, Or.inr (mem_insert _ _), by rw [hΦs, ← h3]⟩
    · have h4 : sSup S ∈ Kb b := by
        rcases huS with h | h
        · exact absurd h h3.ne'
        · exact h.1
      refine ⟨sSup S, Or.inl ⟨h4, h3, huτ.trans h2⟩, ?_⟩
      rw [hΦ _ h3, hcut _ h3 (huτ.trans h2)]
  have hcount : (Φ '' Icc s t).Countable :=
    ((hT.union (by simp)).image Φ).mono himg
  have hivt : uIcc (Φ s) (Φ t) ⊆ Φ '' Icc s t := by
    have := intermediate_value_uIcc (f := Φ) (a := s) (b := t) (by rwa [uIcc_of_le hst])
    rwa [uIcc_of_le hst] at this
  have : Φ s = Φ t := by
    by_contra hne
    have h1 := (hcount.mono hivt).mono (Ioo_subset_Icc_self (a := min (Φ s) (Φ t))
      (b := max (Φ s) (Φ t)))
    rw [Cardinal.Real.Ioo_countable_iff] at h1
    exact absurd h1 (not_le.2 (min_lt_max.2 hne))
  rw [← hΦs, this, hΦ t hlt]

private theorem fibre_aux (f : C(Kst, ℝ)) (hf : Cuts f) (x y : Kst) (b : C)
    (hx : ∀ d, x.val (.inr (.inl d)) = false) (hy : ∀ d, y.val (.inr (.inl d)) = false)
    (hxb : (fun k => x.val (.inl k)) = b) (hyb : (fun k => y.val (.inl k)) = b)
    (hρ : ρ x.val = ρ y.val) (hsub : up b y ⊆ up b x) (hne : up b x ≠ up b y) :
    f x = f y := by
  let H : Set ℝ := up b x \ up b y
  have hHne : H.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    exact fun h => hne (Subset.antisymm (sdiff_eq_empty.1 h) hsub)
  have hHK : H ⊆ Kb b := fun t ht => up_subset b x ht.1
  have hHR : ∀ t ∈ H, ∃ w, Estar b w ∧ ¬ Inf w ∧ h w = t := by
    rintro t ⟨⟨e, he1, he2, rfl⟩, hty⟩
    refine ⟨e.val.2, he1 ▸ e.property, fun hinf => hty ⟨e, he1, ?_, rfl⟩, rfl⟩
    have := congrFun hρ (.inr (.inr ⟨e, hinf⟩))
    exact this.symm.trans he2
  have hbdd : BddBelow H := (isCompact_Kb b).bddBelow.mono hHK
  have hbdd' : BddAbove H := (isCompact_Kb b).bddAbove.mono hHK
  have hclos : closure H ⊆ Kb b := closure_minimal hHK (isCompact_Kb b).isClosed
  have hsK : sInf H ∈ Kb b := hclos (csInf_mem_closure hHne hbdd)
  have htK : sSup H ∈ Kb b := hclos (csSup_mem_closure hHne hbdd')
  have habove : ∀ t ∈ up b y, ∀ τ ∈ H, τ < t := by
    intro t ht τ hτ
    by_contra h
    exact hτ.2 (up_upper b y ht (hHK hτ) (not_lt.1 h))
  have hxup : ∀ t ∈ Kb b, sInf H < t → t ∈ up b x := by
    intro t ht h
    obtain ⟨τ, hτ, hlt⟩ := exists_lt_of_csInf_lt hHne h
    exact up_upper b x hτ.1 ht hlt.le
  have hxlow : ∀ t ∈ up b x, sInf H ≤ t := by
    intro t ht
    by_cases hty : t ∈ up b y
    · obtain ⟨τ, hτ⟩ := hHne
      exact (csInf_le hbdd hτ).trans (habove t hty τ hτ).le
    · exact csInf_le hbdd ⟨ht, hty⟩
  have htx : sSup H ∈ up b x := by
    obtain ⟨τ, hτ⟩ := hHne
    exact up_upper b x hτ.1 htK (le_csSup hbdd' hτ)
  have hyup : ∀ t ∈ Kb b, sSup H < t → t ∈ up b y := by
    intro t ht h
    have htx' : t ∈ up b x := up_upper b x htx ht h.le
    by_contra hty
    exact absurd (le_csSup hbdd' ⟨htx', hty⟩) (not_le.2 h)
  have hylow : ∀ t ∈ up b y, sSup H ≤ t := fun t ht =>
    csSup_le hHne fun τ hτ => (habove t ht τ hτ).le
  have hfx : f x = f (xgt b (sInf H)) := by
    by_cases hs : sInf H ∈ H
    · have : x = xge b (sInf H) := eq_xge x b hx hxb _ fun t ht =>
        ⟨hxlow t, fun h => up_upper b x hs.1 ht h⟩
      conv_lhs => rw [this]
      obtain ⟨w, hw, hwi, hwe⟩ := hHR _ hs
      rw [← hwe]
      exact hf b w hw hwi
    · have : x = xgt b (sInf H) := eq_xgt x b hx hxb _ fun t ht => by
        refine ⟨fun htx' => lt_of_le_of_ne (hxlow t htx') fun h => hs ?_, hxup t ht⟩
        refine ⟨h ▸ htx', fun hty => ?_⟩
        obtain ⟨τ, hτ⟩ := hHne
        have h1 := habove _ hty τ hτ
        exact absurd (csInf_le hbdd hτ) (not_le.2 h1)
      rw [← this]
  have hfy : f y = f (xge b (sSup H)) := by
    by_cases ht : sSup H ∈ H
    · have : y = xgt b (sSup H) := eq_xgt y b hy hyb _ fun t htb =>
        ⟨fun h => lt_of_le_of_ne (hylow t h) fun h' => ht.2 (h' ▸ h), hyup t htb⟩
      obtain ⟨w, hw, hwi, hwe⟩ := hHR _ ht
      conv_lhs => rw [this]
      rw [← hwe]
      exact (hf b w hw hwi).symm
    · have hty : sSup H ∈ up b y := by
        by_contra h
        exact ht ⟨htx, h⟩
      have : y = xge b (sSup H) := eq_xge y b hy hyb _ fun t htb =>
        ⟨hylow t, fun h => up_upper b y hty htb h⟩
      rw [← this]
  rw [hfx, hfy]
  refine gap f hf b _ _ (csInf_le_csSup hHne hbdd hbdd') (fun τ hτ h1 h2 => hHR τ ?_) fun hst => ?_
  · obtain ⟨σ, hσ, hlt⟩ := exists_lt_of_lt_csSup hHne h2
    refine ⟨hxup τ hτ h1, fun hty => ?_⟩
    exact hσ.2 (up_upper b y hty (hHK hσ) hlt.le)
  · have hmem : sSup H ∈ H := by
      obtain ⟨τ, hτ⟩ := hHne
      have h1 : τ = sSup H :=
        le_antisymm (le_csSup hbdd' hτ) (hst.ge.trans (csInf_le hbdd hτ))
      rwa [← h1]
    obtain ⟨w, hw, hwi, hwe⟩ := hHR _ hmem
    rw [← hwe]
    exact hf b w hw hwi

private theorem factor (f : C(Kst, ℝ)) (hf : Cuts f) (x y : Kst) (hρ : ρ x.val = ρ y.val) :
    f x = f y := by
  by_cases hm : ∃ d, x.val (.inr (.inl d)) = true
  · obtain ⟨d, hd⟩ := hm
    have hd' : y.val (.inr (.inl d)) = true := (congrFun hρ (.inr (.inl d))).symm.trans hd
    rw [eq_vk_of_marked x d hd, eq_vk_of_marked y d hd']
  have hx : ∀ d, x.val (.inr (.inl d)) = false := fun d =>
    Bool.eq_false_iff.2 fun h => hm ⟨d, h⟩
  have hy : ∀ d, y.val (.inr (.inl d)) = false := fun d =>
    (congrFun hρ (.inr (.inl d))).symm.trans (hx d)
  let b : C := fun k => x.val (.inl k)
  have hyb : (fun k => y.val (.inl k)) = b :=
    funext fun k => (congrFun hρ (.inl k)).symm
  by_cases hu : up b x = up b y
  · rw [eq_of_up x y b hx hy rfl hyb hu]
  have : up b y ⊆ up b x ∨ up b x ⊆ up b y := by
    refine or_iff_not_imp_left.2 fun h t ht => ?_
    obtain ⟨s, hs, hsx⟩ := not_subset.1 h
    rcases le_total s t with hst | hts
    · exact up_upper b y hs (up_subset b x ht) hst
    · exact absurd (up_upper b x ht (up_subset b y hs) hts) hsx
  rcases this with h | h
  · exact fibre_aux f hf x y b hx hy rfl hyb hρ h hu
  · exact (fibre_aux f hf y x b hy hx hyb rfl hρ.symm h (Ne.symm hu)).symm

/-! ### The space of traces is Borel -/

private def Cstar : Set (D → ℝ) := {g | ∃ f : C(Kst, ℝ), ∀ d, g d = f (vk d)}

private theorem isClopen_above (i : ℕ) : IsClopen {w : C | q i < h w} := by
  refine ⟨?_, isOpen_lt continuous_const continuous_h⟩
  have : {w : C | q i < h w} = {w | q i ≤ h w} := by
    ext w
    exact ⟨fun hw => show q i ≤ h w from le_of_lt hw,
      fun hw => lt_of_le_of_ne hw fun h' => q_notMem i ⟨w, h'.symm⟩⟩
  rw [this]
  exact isClosed_le continuous_const continuous_h

private theorem continuous_v (d : D) : Continuous fun e : Es => v d (.inr (.inr e)) := by
  refine (continuous_boolIndicator_iff_isClopen
    ({e : Es | ∀ i : Fin d.1, d.2.1 i = e.val.1 i} ∩ {e : Es | q d.2.2 < h e.val.2})).2
    (IsClopen.inter ?_ ?_) |>.congr fun e => ?_
  · have : {e : Es | ∀ i : Fin d.1, d.2.1 i = e.val.1 i} =
        (fun e : Es => fun i : Fin d.1 => e.val.1 i) ⁻¹' {d.2.1} := by
      ext e
      simp [funext_iff, eq_comm]
    rw [this]
    refine (isClopen_discrete _).preimage (continuous_pi fun i => ?_)
    exact (continuous_apply _).comp (continuous_fst.comp continuous_subtypeVal)
  · exact (isClopen_above _).preimage (continuous_snd.comp continuous_subtypeVal)
  · rw [Bool.eq_iff_iff, ← Set.mem_iff_boolIndicator]
    simp [v]

private abbrev Data := Σ F : Finset (ℕ ⊕ D), Σ r : ℕ, (F → Bool) × (Fin r → Bool) → ℚ

private noncomputable def table (w : Data) (p : Fin w.2.1 → Es) (x : Js → Bool) : ℝ :=
  w.2.2 (fun j => x (Sum.map id Sum.inl j.val), fun i => x (.inr (.inr (p i))))

private theorem continuous_table (w : Data) (p : Fin w.2.1 → Es) :
    Continuous fun x : Kst => table w p x.val := by
  let F : (w.1 → Bool) × (Fin w.2.1 → Bool) → ℝ := fun u => w.2.2 u
  have hc : Continuous fun x : Kst => ((fun j : w.1 => x.val (Sum.map id Sum.inl j.val)),
      fun i => x.val (.inr (.inr (p i)))) :=
    (continuous_pi fun _ => (continuous_apply _).comp continuous_subtypeVal).prodMk
      (continuous_pi fun _ => (continuous_apply _).comp continuous_subtypeVal)
  exact (continuous_of_discreteTopology (f := F)).comp hc

private theorem isClosed_tables (w : Data) (c : ℝ) :
    IsClosed {g : D → ℝ | ∃ p : Fin w.2.1 → Es, ∀ d, |g d - table w p (v d)| ≤ c} := by
  let S : Set ((Fin w.2.1 → Es) × (D → ℝ)) := {z | ∀ d, |z.2 d - table w z.1 (v d)| ≤ c}
  have hS : IsClosed S := by
    have : S = ⋂ d, {z | |z.2 d - table w z.1 (v d)| ≤ c} := by
      ext z
      simp [S]
    rw [this]
    refine isClosed_iInter fun d => isClosed_le (Continuous.abs ?_) continuous_const
    refine ((continuous_apply d).comp continuous_snd).sub ?_
    let F : (w.1 → Bool) × (Fin w.2.1 → Bool) → ℝ := fun u => w.2.2 u
    have hc : Continuous fun z : (Fin w.2.1 → Es) × (D → ℝ) =>
        ((fun j : w.1 => v d (Sum.map id Sum.inl j.val)),
          fun i => v d (.inr (.inr (z.1 i)))) :=
      continuous_const.prodMk (continuous_pi fun i =>
        (continuous_v d).comp ((continuous_apply i).comp continuous_fst))
    exact (continuous_of_discreteTopology (f := F)).comp hc
  have : {g : D → ℝ | ∃ p : Fin w.2.1 → Es, ∀ d, |g d - table w p (v d)| ≤ c} =
      Prod.snd '' S := by
    ext g
    constructor
    · rintro ⟨p, hp⟩
      exact ⟨(p, g), hp, rfl⟩
    · rintro ⟨⟨p, g'⟩, hp, rfl⟩
      exact ⟨p, hp⟩
  rw [this]
  exact isClosedMap_snd_of_compactSpace _ hS

private theorem exists_table (f : C(Kst, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (w : Data) (p : Fin w.2.1 → Es), ∀ x : Kst, |f x - table w p x.val| ≤ 3 * ε := by
  classical
  have hloc : ∀ x : Kst, ∃ I : Finset Js, ∀ y : Kst, (∀ j ∈ I, y.val j = x.val j) →
      |f y - f x| < ε := by
    intro x
    have hO : IsOpen {y : Kst | |f y - f x| < ε} :=
      isOpen_lt (f.continuous.sub continuous_const).abs continuous_const
    obtain ⟨O, hO', hOeq⟩ := isOpen_induced_iff.1 hO
    have hxO : x.val ∈ O := by
      have : x ∈ Subtype.val ⁻¹' O := by
        rw [hOeq]
        simpa using hε
      exact this
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO' _ hxO
    refine ⟨I, fun y hy => ?_⟩
    have : y ∈ Subtype.val ⁻¹' O := hsub fun j hj => by
      rw [hy j hj]
      exact (hu j hj).2
    rwa [hOeq] at this
  choose I hI using hloc
  let U : Kst → Set Kst := fun x => {y | ∀ j ∈ I x, y.val j = x.val j}
  have hU : ∀ x, IsOpen (U x) := fun x => by
    have : U x = ⋂ j ∈ I x, Subtype.val ⁻¹' {y : Js → Bool | y j = x.val j} := by
      ext y
      simp [U]
    rw [this]
    exact isOpen_biInter_finset fun j _ => (isOpen_coord _ _).preimage continuous_subtypeVal
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU fun x _ =>
    mem_iUnion.2 ⟨x, fun _ _ => rfl⟩
  let T : Finset Js := t.biUnion I
  have osc : ∀ x y : Kst, (∀ j ∈ T, x.val j = y.val j) → |f x - f y| ≤ 2 * ε := by
    intro x y hxy
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    have hyz : ∀ j ∈ I z, y.val j = z.val j := fun j hj => by
      rw [← hxy j (Finset.mem_biUnion.2 ⟨z, hz, hj⟩)]
      exact hxz j hj
    have h1 := hI z x hxz
    have h2 := hI z y hyz
    rw [abs_sub_comm] at h2
    linarith [abs_sub_le (f x) (f z) (f y)]
  let F : Finset (ℕ ⊕ D) := T.preimage (Sum.map id Sum.inl)
    (Sum.map_injective.2 ⟨injective_id, Sum.inl_injective⟩).injOn
  let G : Finset Es := T.preimage (Sum.inr ∘ Sum.inr) (Sum.inr_injective.comp
    Sum.inr_injective).injOn
  let p : Fin G.card → Es := fun i => (G.equivFin.symm i).val
  have pat : ∀ u : (F → Bool) × (Fin G.card → Bool), ∃ c : ℚ, ∀ x : Kst,
      (fun j : F => x.val (Sum.map id Sum.inl j.val)) = u.1 →
      (fun i => x.val (.inr (.inr (p i)))) = u.2 → |f x - c| ≤ 3 * ε := by
    intro u
    by_cases hex : ∃ x : Kst, (fun j : F => x.val (Sum.map id Sum.inl j.val)) = u.1 ∧
        (fun i => x.val (.inr (.inr (p i)))) = u.2
    · obtain ⟨x, hx1, hx2⟩ := hex
      obtain ⟨c, hc1, hc2⟩ := exists_rat_btwn (show f x - ε < f x + ε by linarith)
      refine ⟨c, fun y hy1 hy2 => ?_⟩
      have h1 := osc y x fun j hj => by
        rcases j with k | d | e
        · exact congrFun (hy1.trans hx1.symm) ⟨.inl k, Finset.mem_preimage.2 hj⟩
        · exact congrFun (hy1.trans hx1.symm) ⟨.inr d, Finset.mem_preimage.2 hj⟩
        · have he : e ∈ G := Finset.mem_preimage.2 hj
          have := congrFun (hy2.trans hx2.symm) (G.equivFin ⟨e, he⟩)
          simpa [p] using this
      have h2 : |f x - c| ≤ ε := abs_le.2 ⟨by linarith, by linarith⟩
      linarith [abs_sub_le (f y) (f x) (c : ℝ)]
    · exact ⟨0, fun x h1 h2 => absurd ⟨x, h1, h2⟩ hex⟩
  choose φ hφ using pat
  exact ⟨⟨F, G.card, φ⟩, p, fun x => hφ _ x rfl rfl⟩

private theorem measurableSet_Cstar : MeasurableSet Cstar := by
  have : Cstar = ⋂ k : ℕ, ⋃ w : Data,
      {g : D → ℝ | ∃ p : Fin w.2.1 → Es, ∀ d, |g d - table w p (v d)| ≤ 1 / (k + 1)} := by
    ext g
    rw [mem_iInter]
    constructor
    · rintro ⟨f, hf⟩ k
      have hk : (0 : ℝ) < 1 / (k + 1) / 3 := by positivity
      obtain ⟨w, p, h⟩ := exists_table f hk
      refine mem_iUnion.2 ⟨w, p, fun d => ?_⟩
      rw [hf]
      exact (h (vk d)).trans_eq (by ring)
    · intro hg
      choose w p hp using fun k => mem_iUnion.1 (hg k)
      let G : ℕ → C(Kst, ℝ) := fun k =>
        ⟨fun x => table (w k) (p k) x.val, continuous_table _ _⟩
      have hdist : ∀ k l, dist (G k) (G l) ≤ 1 / (k + 1) + 1 / (l + 1) := by
        intro k l
        refine (ContinuousMap.dist_le (by positivity)).2 fun x => ?_
        refine denseRange_vk.induction_on (p := fun x => dist (G k x) (G l x) ≤ _) x
          (isClosed_le ((G k).continuous.dist (G l).continuous) continuous_const) fun d => ?_
        have h1 := hp k d
        have h2 := hp l d
        rw [abs_sub_comm] at h1
        rw [Real.dist_eq]
        exact (abs_sub_le _ (g d) _).trans (add_le_add h1 h2)
      have hcau : CauchySeq G := by
        refine Metric.cauchySeq_iff'.2 fun ε hε => ?_
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
        refine ⟨N, fun n hn => (hdist n N).trans_lt ?_⟩
        have : (1 : ℝ) / (n + 1) ≤ 1 / (N + 1) := by
          refine one_div_le_one_div_of_le (by positivity) ?_
          exact_mod_cast Nat.succ_le_succ hn
        linarith
      obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete hcau
      refine ⟨f, fun d => ?_⟩
      have h1 : Tendsto (fun k => G k (vk d)) atTop (𝓝 (f (vk d))) :=
        ((ContinuousEvalConst.continuous_eval_const (vk d)).tendsto f).comp hf
      have h2 : Tendsto (fun k => G k (vk d)) atTop (𝓝 (g d)) := by
        refine tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ => dist_nonneg) (fun k => ?_)
          tendsto_one_div_add_atTop_nhds_zero_nat)
        rw [Real.dist_eq, abs_sub_comm]
        exact hp k d
      exact tendsto_nhds_unique h2 h1
  rw [this]
  exact MeasurableSet.iInter fun k => MeasurableSet.iUnion fun w =>
    (isClosed_tables w _).measurableSet

private def Bad (w : C) (c : ℝ) (N : ℕ) (i j : ℕ → ℕ) : Set (D → ℝ) :=
  {g | ∃ b, Estar b w ∧ ∀ n ≥ N, c ≤ |g (mk b n (i n)) - g (mk b n (j n))|}

private theorem isClosed_Bad (w : C) (c : ℝ) (N : ℕ) (i j : ℕ → ℕ) : IsClosed (Bad w c N i j) := by
  let S : Set (C × (D → ℝ)) :=
    {z | Estar z.1 w ∧ ∀ n ≥ N, c ≤ |z.2 (mk z.1 n (i n)) - z.2 (mk z.1 n (j n))|}
  have hcont : ∀ (n : ℕ) (i : ℕ), Continuous fun z : C × (D → ℝ) => z.2 (mk z.1 n i) := by
    intro n i
    let F : (D → ℝ) × (Fin n → Bool) → ℝ := fun u => u.1 ⟨n, u.2, ⟨min i n, by omega⟩⟩
    have hF : Continuous F := continuous_prod_of_discrete_right.2 fun u =>
      continuous_apply (A := fun _ : D => ℝ) ⟨n, u, ⟨min i n, by omega⟩⟩
    have hc : Continuous fun z : C × (D → ℝ) => (z.2, fun k : Fin n => z.1 k) :=
      continuous_snd.prodMk (continuous_pi fun k => (continuous_apply _).comp continuous_fst)
    exact hF.comp hc
  have hS : IsClosed S := by
    have : S = (Prod.fst ⁻¹' {b | Estar b w}) ∩ ⋂ n, ⋂ (_ : N ≤ n),
        {z : C × (D → ℝ) | c ≤ |z.2 (mk z.1 n (i n)) - z.2 (mk z.1 n (j n))|} := by
      ext z
      simp [S]
    rw [this]
    refine IsClosed.inter (IsClosed.preimage continuous_fst ?_)
      (isClosed_iInter fun n => isClosed_iInter fun _ =>
        isClosed_le continuous_const ((hcont n _).sub (hcont n _)).abs)
    exact isClosed_Estar.preimage
      (continuous_id.prodMk continuous_const : Continuous fun b : C => (b, w))
  have : Bad w c N i j = Prod.snd '' S := by
    ext g
    constructor
    · rintro ⟨b, h1, h2⟩
      exact ⟨(b, g), ⟨h1, h2⟩, rfl⟩
    · rintro ⟨⟨b, g'⟩, ⟨h1, h2⟩, rfl⟩
      exact ⟨b, h1, h2⟩
  rw [this]
  exact isClosedMap_snd_of_compactSpace _ hS

private def Traces : Set (D → ℝ) := {g | ∃ f : C(K, ℝ), ∀ d, g d = f (mD d)}

private theorem measurableSet_Traces : MeasurableSet Traces := by
  choose lo hlo using exists_seq_ge
  choose hi hhi using exists_seq_gt
  have limlo : ∀ (f : C(Kst, ℝ)) (g : D → ℝ), (∀ d, g d = f (vk d)) → ∀ b s,
      Tendsto (fun n => g (mk b n (lo s n))) atTop (𝓝 (f (xge b s))) := by
    intro f g hg b s
    simp only [hg]
    exact (f.continuous.tendsto _).comp
      (tendsto_subtype_rng.2 (tendsto_mk b (lo s) _ (hlo s)))
  have limhi : ∀ (f : C(Kst, ℝ)) (g : D → ℝ), (∀ d, g d = f (vk d)) → ∀ b s,
      Tendsto (fun n => g (mk b n (hi s n))) atTop (𝓝 (f (xgt b s))) := by
    intro f g hg b s
    simp only [hg]
    exact (f.continuous.tendsto _).comp
      (tendsto_subtype_rng.2 (tendsto_mk b (hi s) _ (hhi s)))
  have : Traces = Cstar ∩ (⋃ w ∈ {w : C | ¬ Inf w}, ⋃ k : ℕ, ⋃ N : ℕ,
      Bad w (1 / (k + 1)) N (lo (h w)) (hi (h w)))ᶜ := by
    ext g
    constructor
    · rintro ⟨f, hf⟩
      let f' : C(Kst, ℝ) := f.comp ⟨πK, continuous_πK⟩
      have hf' : ∀ d, g d = f' (vk d) := hf
      refine ⟨⟨f', hf'⟩, fun hbad => ?_⟩
      simp only [mem_iUnion] at hbad
      obtain ⟨w, hw, k, N, b, hb, hge⟩ := hbad
      have hfib : πK (xge b (h w)) = πK (xgt b (h w)) := by
        refine Subtype.ext (funext fun j => ?_)
        rcases j with k | d | e
        · rfl
        · rfl
        · change pt b (h w ≤ ·) (.inr (.inr e.val)) = pt b (h w < ·) (.inr (.inr e.val))
          simp only [pt, decide_eq_decide]
          refine and_congr_right fun _ => ⟨fun h1 => lt_of_le_of_ne h1 fun h2 => hw ?_, le_of_lt⟩
          rw [injective_h h2]
          exact e.property
      have h1 := ((limlo f' g hf' b (h w)).sub (limhi f' g hf' b (h w))).abs
      have h2 : f' (xge b (h w)) = f' (xgt b (h w)) := congrArg f hfib
      rw [h2, sub_self, abs_zero] at h1
      have h3 := ge_of_tendsto h1 ((eventually_ge_atTop N).mono hge)
      exact absurd h3 (not_le.2 (by positivity))
    · rintro ⟨⟨f, hf⟩, hbad⟩
      have hcuts : Cuts f := by
        intro b w hbw hw
        by_contra hne
        have hpos : 0 < |f (xge b (h w)) - f (xgt b (h w))| := abs_pos.2 (sub_ne_zero.2 hne)
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
        have h1 := ((limlo f g hf b (h w)).sub (limhi f g hf b (h w))).abs
        obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.eventually_const_le hk)
        refine hbad ?_
        simp only [mem_iUnion]
        exact ⟨w, hw, k, N, b, hbw, hN⟩
      let π : C(Kst, K) := ⟨πK, continuous_πK⟩
      have hq : IsQuotientMap π :=
        IsClosedMap.isQuotientMap continuous_πK.isClosedMap continuous_πK surjective_πK
      have hfac : Function.FactorsThrough f π := fun x y hxy =>
        factor f hcuts x y (Subtype.ext_iff.1 hxy)
      let f' : C(K, ℝ) := hq.lift f hfac
      refine ⟨f', fun d => ?_⟩
      have := hq.lift_comp f hfac
      rw [hf]
      exact (DFunLike.congr_fun this (vk d)).symm
  rw [this]
  refine measurableSet_Cstar.inter (MeasurableSet.compl ?_)
  refine MeasurableSet.biUnion countable_not_inf fun w _ => ?_
  exact MeasurableSet.iUnion fun k => MeasurableSet.iUnion fun N =>
    (isClosed_Bad _ _ _ _ _).measurableSet

/-! ### The compactum is Rosenthal -/

private theorem baire_one_indicator {P : Type} [TopologicalSpace P] [MetrizableSpace P]
    (F O : Set P) (hF : IsClosed F) (hO : IsOpen O) (u : P → ℝ)
    (h1 : ∀ p, p ∈ F ∩ O → u p = 1) (h0 : ∀ p, p ∉ F ∩ O → u p = 0) :
    ∃ f : ℕ → C(P, ℝ), ∀ p, Tendsto (fun n => f n p) atTop (𝓝 (u p)) := by
  classical
  let := metrizableSpaceMetric P
  have hδ : ∀ n : ℕ, (0 : ℝ) < 1 / (n + 1) := fun n => by positivity
  have lim : ∀ (S : Set P), IsClosed S → ∀ p, Tendsto
      (fun n => (thickenedIndicator (hδ n) S p : ℝ)) atTop (𝓝 (S.indicator 1 p)) := by
    intro S hS p
    have := tendsto_pi_nhds.1 (thickenedIndicator_tendsto_indicator_closure hδ
      tendsto_one_div_add_atTop_nhds_zero_nat S) p
    rw [hS.closure_eq] at this
    have h2 := (NNReal.continuous_coe.tendsto _).comp this
    by_cases hp : p ∈ S
    · simpa [Function.comp_def, hp] using h2
    · simpa [Function.comp_def, hp] using h2
  refine ⟨fun n => ⟨fun p => (thickenedIndicator (hδ n) F p : ℝ) *
    (1 - (thickenedIndicator (hδ n) Oᶜ p : ℝ)), ?_⟩, fun p => ?_⟩
  · exact (NNReal.continuous_coe.comp (thickenedIndicator (hδ n) F).continuous).mul
      (continuous_const.sub
        (NNReal.continuous_coe.comp (thickenedIndicator (hδ n) Oᶜ).continuous))
  have h2 := (lim F hF p).mul ((lim Oᶜ hO.isClosed_compl p).const_sub 1)
  have h3 : u p = F.indicator 1 p * (1 - Oᶜ.indicator 1 p) := by
    by_cases hpF : p ∈ F <;> by_cases hpO : p ∈ O
    · rw [h1 p ⟨hpF, hpO⟩]
      simp [hpF, hpO]
    · rw [h0 p fun h => hpO h.2]
      simp [hpF, hpO]
    · rw [h0 p fun h => hpF h.1]
      simp [hpF]
    · rw [h0 p fun h => hpF h.1]
      simp [hpF]
  rw [h3]
  exact h2

private def real (b : Bool) : ℝ := cond b 1 0

private theorem isRosenthal : IsRosenthalCompact K := by
  refine ⟨inferInstance, inferInstance, J, inferInstance, fun k j => real (k.val j), inferInstance,
    ?_, fun k => ?_⟩
  · have hc : Continuous fun k : K => fun j => real (k.val j) :=
      continuous_pi fun j => (continuous_of_discreteTopology (f := real)).comp
        ((continuous_apply j).comp continuous_subtypeVal)
    refine (hc.isClosedEmbedding fun a b hab => ?_).isEmbedding
    refine Subtype.ext (funext fun j => ?_)
    have := congrFun hab j
    revert this
    cases a.val j <;> cases b.val j <;> simp [real]
  obtain ⟨x, rfl⟩ := surjective_πK k
  have hE : ∃ f : ℕ → C(Ep, ℝ), ∀ p, Tendsto (fun n => f n p) atTop
      (𝓝 (real (x.val (.inr (.inr p.val))))) := by
    have hpa : Continuous fun p : Ep => p.val.val.1 :=
      continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
    have hpw : Continuous fun p : Ep => h p.val.val.2 :=
      continuous_h.comp (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
    by_cases hm : ∃ d, x.val (.inr (.inl d)) = true
    · obtain ⟨d, hd⟩ := hm
      have hx := eq_vk_of_marked x d hd
      let g : C(Ep, ℝ) := ⟨fun p => real (v d (.inr (.inr p.val))),
        (continuous_of_discreteTopology (f := real)).comp
          ((continuous_v d).comp continuous_subtypeVal)⟩
      refine ⟨fun _ => g, fun p => ?_⟩
      rw [hx]
      exact tendsto_const_nhds
    have hx : ∀ d, x.val (.inr (.inl d)) = false := fun d =>
      Bool.eq_false_iff.2 fun h => hm ⟨d, h⟩
    let b : C := fun k => x.val (.inl k)
    have hmem : ∀ p : Ep, x.val (.inr (.inr p.val)) = true ↔
        p.val.val.1 = b ∧ h p.val.val.2 ∈ up b x := by
      intro p
      constructor
      · intro hp
        have h1 : p.val.val.1 = b := slice_of_unmarked x hx p.val hp
        exact ⟨h1, h1 ▸ (mem_up x p.val).1 hp⟩
      · rintro ⟨h1, h2⟩
        exact (mem_up x p.val).2 (h1 ▸ h2)
    have key : ∀ F O : Set Ep, IsClosed F → IsOpen O →
        (∀ p : Ep, p ∈ F ∩ O ↔ x.val (.inr (.inr p.val)) = true) →
        ∃ f : ℕ → C(Ep, ℝ), ∀ p, Tendsto (fun n => f n p) atTop
          (𝓝 (real (x.val (.inr (.inr p.val))))) := by
      intro F O hF hO hFO
      refine baire_one_indicator F O hF hO _ (fun p hp => ?_) fun p hp => ?_
      · rw [(hFO p).1 hp]
        rfl
      · rw [Bool.eq_false_iff.2 fun h => hp ((hFO p).2 h)]
        rfl
    have hslice : IsClosed {p : Ep | p.val.val.1 = b} := isClosed_eq hpa continuous_const
    rcases eq_empty_or_nonempty (up b x) with he | hne
    · refine key ∅ ∅ isClosed_empty isOpen_empty fun p => ?_
      rw [hmem, he]
      simp
    have hbdd : BddBelow (up b x) := (isCompact_Kb b).bddBelow.mono (up_subset b x)
    have hsK : sInf (up b x) ∈ Kb b :=
      closure_minimal (up_subset b x) (isCompact_Kb b).isClosed (csInf_mem_closure hne hbdd)
    by_cases hs : sInf (up b x) ∈ up b x
    · refine key ({p | p.val.val.1 = b} ∩ {p | sInf (up b x) ≤ h p.val.val.2}) univ
        (hslice.inter (isClosed_le continuous_const hpw)) isOpen_univ fun p => ?_
      rw [hmem, inter_univ]
      refine and_congr_right fun h1 => ⟨fun h2 => ?_, fun h2 => csInf_le hbdd h2⟩
      exact up_upper b x hs ⟨_, h1 ▸ p.val.property, rfl⟩ h2
    · refine key {p | p.val.val.1 = b} {p | sInf (up b x) < h p.val.val.2} hslice
        (isOpen_lt continuous_const hpw) fun p => ?_
      rw [hmem]
      refine and_congr_right fun h1 => ⟨fun h2 => ?_, fun h2 => ?_⟩
      · obtain ⟨t, ht, hlt⟩ := exists_lt_of_csInf_lt hne h2
        exact up_upper b x ht ⟨_, h1 ▸ p.val.property, rfl⟩ hlt.le
      · exact lt_of_le_of_ne (csInf_le hbdd h2) fun h3 => hs (h3 ▸ h2)
  obtain ⟨f, hf⟩ := hE
  refine ⟨fun n => ⟨Sum.elim (fun j => real (x.val (.inl j)))
    (Sum.elim (fun d => real (x.val (.inr (.inl d)))) (f n)), ?_⟩, fun j => ?_⟩
  · exact continuous_of_discreteTopology.sumElim
      (continuous_of_discreteTopology.sumElim (f n).continuous)
  rcases j with j | d | p
  · exact tendsto_const_nhds
  · exact tendsto_const_nhds
  · exact hf p

/-! ### There is no embedding into the Baire class one functions on the Cantor set -/

private theorem not_embeds : ¬ ∃ e : K → ((ℕ → Bool) → ℝ),
    IsEmbedding e ∧ ∀ k : K, IsBaireOneFun (e k) := by
  rintro ⟨e, he, hB⟩
  obtain ⟨lo, hlo⟩ : ∃ t : ℝ, ∀ w : C, t ≤ h w := by
    obtain ⟨t, ht⟩ := (isCompact_range continuous_h).bddBelow
    exact ⟨t, fun w => ht (mem_range_self w)⟩
  obtain ⟨hi, hhi⟩ : ∃ t : ℝ, ∀ w : C, h w < t := by
    obtain ⟨t, ht⟩ := (isCompact_range continuous_h).bddAbove
    exact ⟨t + 1, fun w => (ht (mem_range_self w)).trans_lt (lt_add_one t)⟩
  have limit : ∀ s : ℝ, ∃ i : ℕ → ℕ, ∀ b c, Tendsto (fun n => e (mD (mk b n (i n))) c) atTop
      (𝓝 (e (πK (xge b s)) c)) := by
    intro s
    obtain ⟨i, hi⟩ := exists_seq_ge s
    refine ⟨i, fun b c => ?_⟩
    have h1 : Tendsto (fun n => vk (mk b n (i n))) atTop (𝓝 (xge b s)) :=
      tendsto_subtype_rng.2 (tendsto_mk b i _ hi)
    exact tendsto_pi_nhds.1 ((he.continuous.comp continuous_πK).continuousAt.tendsto.comp h1) c
  obtain ⟨i, hil⟩ := limit lo
  obtain ⟨j, hjl⟩ := limit hi
  let δ : C × C → ℝ := fun z => e (πK (xge z.1 lo)) z.2 - e (πK (xge z.1 hi)) z.2
  have hmeas : ∀ (s : ℝ) (i : ℕ → ℕ), (∀ b c, Tendsto (fun n => e (mD (mk b n (i n))) c) atTop
      (𝓝 (e (πK (xge b s)) c))) → Measurable fun z : C × C => e (πK (xge z.1 s)) z.2 := by
    intro s i hil
    refine measurable_of_tendsto_metrizable
      (f := fun n (z : C × C) => e (mD (mk z.1 n (i n))) z.2) (fun n => ?_)
      (tendsto_pi_nhds.2 fun z => hil z.1 z.2)
    let F : C × (Fin n → Bool) → ℝ := fun u => e (mD ⟨n, u.2, ⟨min (i n) n, by omega⟩⟩) u.1
    have hF : Measurable F := by
      refine measurable_from_prod_countable_left fun u => ?_
      obtain ⟨g, hg⟩ := hB (mD ⟨n, u, ⟨min (i n) n, by omega⟩⟩)
      exact measurable_of_tendsto_metrizable (fun m => (g m).continuous.measurable)
        (tendsto_pi_nhds.2 hg)
    have hc : Measurable fun z : C × C => (z.2, fun k : Fin n => z.1 k) :=
      measurable_snd.prodMk (Measurable.of_eval fun k : Fin n =>
        (measurable_pi_apply (X := fun _ : ℕ => Bool) k.val).comp measurable_fst)
    exact hF.comp hc
  have hδ : Measurable δ := (hmeas lo i hil).sub (hmeas hi j hjl)
  have hsec : ∀ b, ∃ F : ℕ → Set C, (∀ n, IsClosed (F n)) ∧
      {c | (b, c) ∈ {z | δ z ≠ 0}} = ⋃ n, F n := by
    intro b
    obtain ⟨g1, hg1⟩ := hB (πK (xge b lo))
    obtain ⟨g2, hg2⟩ := hB (πK (xge b hi))
    have hlim : ∀ c, Tendsto (fun n => |g1 n c - g2 n c|) atTop (𝓝 |δ (b, c)|) := fun c =>
      ((hg1 c).sub (hg2 c)).abs
    let F : ℕ → ℕ → Set C := fun k N =>
      ⋂ n, ⋂ (_ : N ≤ n), {c | 1 / ((k : ℝ) + 1) ≤ |g1 n c - g2 n c|}
    refine ⟨fun m => F m.unpair.1 m.unpair.2, fun m => ?_, ?_⟩
    · exact isClosed_iInter fun n => isClosed_iInter fun _ =>
        isClosed_le continuous_const ((g1 n).continuous.sub (g2 n).continuous).abs
    ext c
    rw [mem_iUnion]
    constructor
    · intro hc
      have hpos : 0 < |δ (b, c)| := abs_pos.2 hc
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
      obtain ⟨N, hN⟩ := eventually_atTop.1 ((hlim c).eventually_const_le hk)
      refine ⟨Nat.pair k N, ?_⟩
      rw [Nat.unpair_pair]
      exact mem_iInter₂.2 hN
    · rintro ⟨m, hm⟩
      have h1 := ge_of_tendsto (hlim c)
        (eventually_atTop.2 ⟨m.unpair.2, fun n hn => mem_iInter₂.1 hm n hn⟩)
      exact abs_pos.1 (lt_of_lt_of_le (by positivity) h1)
  have hproj := measurableSet_proj {z | δ z ≠ 0} (hδ (measurableSet_singleton 0).compl) hsec
  have hPA : Prod.fst '' {z | δ z ≠ 0} = PA := by
    ext b
    rw [← exists_branch_iff]
    have hne : (∃ c, δ (b, c) ≠ 0) ↔ πK (xge b lo) ≠ πK (xge b hi) := by
      constructor
      · rintro ⟨c, hc⟩ heq
        exact hc (by simp [δ, heq])
      · intro hne
        by_contra hall
        push Not at hall
        exact hne (he.injective (funext fun c => sub_eq_zero.1 (hall c)))
    have hbr : πK (xge b lo) ≠ πK (xge b hi) ↔ ∃ w, Estar b w ∧ Inf w := by
      constructor
      · intro hne
        by_contra hall
        refine hne (Subtype.ext (funext fun j => ?_))
        rcases j with k | d | p
        · rfl
        · rfl
        · have hb : p.val.val.1 ≠ b := fun h1 => hall ⟨_, h1 ▸ p.val.property, p.property⟩
          change pt b (lo ≤ ·) (.inr (.inr p.val)) = pt b (hi ≤ ·) (.inr (.inr p.val))
          simp [pt, hb]
      · rintro ⟨w, hw, hinf⟩ heq
        let p : Ep := ⟨⟨(b, w), hw⟩, hinf⟩
        have := congrFun (congrArg Subtype.val heq) (.inr (.inr p))
        change pt b (lo ≤ ·) (.inr (.inr p.val)) = pt b (hi ≤ ·) (.inr (.inr p.val)) at this
        simp [pt, p, hlo w, not_le.2 (hhi w)] at this
    rw [← hbr, ← hne]
    constructor
    · rintro ⟨⟨b', c⟩, hc, rfl⟩
      exact ⟨c, hc⟩
    · rintro ⟨c, hc⟩
      exact ⟨(b, c), hc, rfl⟩
  exact not_measurableSet_PA (hPA ▸ hproj)

/-- The Marciszewski–Pol conjecture fails: there is a separable Rosenthal compactum with Borel
trace space on a countable dense set which does not embed into `B₁(2^ℕ)`. -/
theorem disproved : ¬ MarciszewskiPolConjectureBorelRestrictionIffBaireOneCantor := by
  intro H
  have hcount : (range mD).Countable := countable_range mD
  refine not_embeds ((H K (range mD) isRosenthal hcount denseRange_mD).1 ?_)
  have hψ : Continuous fun g : range mD → ℝ => fun d => g ⟨mD d, mem_range_self d⟩ :=
    continuous_pi fun _ => continuous_apply _
  have heq : {g : range mD → ℝ | ∃ f : C(K, ℝ), ∀ d : range mD, g d = f d.val} =
      (fun g : range mD → ℝ => fun d => g ⟨mD d, mem_range_self d⟩) ⁻¹' Traces := by
    ext g
    constructor
    · rintro ⟨f, hf⟩
      exact ⟨f, fun d => hf _⟩
    · rintro ⟨f, hf⟩
      refine ⟨f, ?_⟩
      rintro ⟨_, d, rfl⟩
      exact hf d
  rw [heq]
  intro 𝒮 hopen hcompl hunion
  have : Countable (range mD) := hcount.to_subtype
  let : MeasurableSpace (range mD → ℝ) := borel _
  have : BorelSpace (range mD → ℝ) := ⟨rfl⟩
  have hm := hψ.measurable measurableSet_Traces
  let m : MeasurableSpace (range mD → ℝ) :=
    { MeasurableSet' := fun A => A ∈ 𝒮
      measurableSet_empty := by simpa using hcompl _ (hopen univ isOpen_univ)
      measurableSet_compl := hcompl
      measurableSet_iUnion := hunion }
  have hle : borel (range mD → ℝ) ≤ m := MeasurableSpace.generateFrom_le hopen
  exact hle _ hm

end TopologyByExample.OpenProblems.Resolved.TbeOp0393
