/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.RichTrees.Surgery
import Mathlib.Topology.Instances.Nat

/-!
# Three ways to thin a rich tree around a frame

Let a frame lie in a rich tree. If below every rich subtree there is one with a small set of
branches, for a σ-ideal of small sets, then the frame lies in a rich subtree with a small set of
branches. If every node has an extension the cylinder of which is contained in an open set `V`, then
the frame lies in a rich subtree the branches of which have their closure inside `V`. If every
branch belongs to almost all members of a sequence of open sets, and thinning is allowed at the good
nodes, then for almost all members the frame lies in a rich subtree with all branches in this
member.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter OnePoint Topology

namespace TopologyByExample.RichTrees

open TopologyByExample.RichTrees.Frame

variable {κ : Bool} {T R : Set Word} {r s : Word} {V : Set Point} {J : Set Point → Prop}

/-! ### Small sets of branches -/

/-- A σ-ideal of sets of sequences. -/
structure IsSmall (J : Set Point → Prop) : Prop where
  mono : ∀ {S S'}, S ⊆ S' → J S' → J S
  iUnion : ∀ {f : ℕ → Set Point}, (∀ n, J (f n)) → J (⋃ n, f n)
  empty : J ∅

theorem IsSmall.countable_iUnion {ι : Type*} [Countable ι] (hJ : IsSmall J) {f : ι → Set Point}
    (h : ∀ i, J (f i)) : J (⋃ i, f i) := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · rw [iUnion_of_empty]
    exact hJ.empty
  · obtain ⟨e, he⟩ := exists_surjective_nat ι
    rw [← he.iUnion_comp]
    exact hJ.iUnion fun n ↦ h (e n)

theorem IsSmall.image (hJ : IsSmall J) (g : Point → Point) : IsSmall fun S ↦ J (g '' S) :=
  ⟨fun h ↦ hJ.mono (image_mono h), fun h ↦ by rw [image_iUnion]; exact hJ.iUnion h,
    by rw [image_empty]; exact hJ.empty⟩

/-- Every rich subtree contains a rich tree with a small set of branches. -/
def DenseBelow (κ : Bool) (J : Set Point → Prop) (T : Set Word) : Prop :=
  ∀ R ⊆ T, Rich κ R → [] ∈ R → ∃ U ⊆ R, Rich κ U ∧ [] ∈ U ∧ J (body U)

theorem DenseBelow.quot (h : DenseBelow κ J T) (hJ : IsSmall J) (h0 : [] ∈ T) (v : Letter) :
    DenseBelow κ (fun S ↦ J (cons v '' S)) (quot T v) := by
  intro R hRT hR hR0
  let R' : Letter → Set Word := fun w ↦ {u | w = v ∧ u ∈ R}
  have hR' (w) : Rich κ (R' w) := by
    by_cases hw : w = v
    · have : R' w = R := by simp only [hw, true_and, ofPred_mem_eq, R']
      exact this ▸ hR
    · have : R' w = ∅ := by simp only [hw, false_and, ofPred_false, R']
      exact this ▸ .empty
  obtain ⟨U, hU, hUr, hU0, hUJ⟩ := h (mk R') (mk_subset h0 fun w u hu ↦ by
    obtain ⟨rfl, hu⟩ := hu
    exact hRT hu) (rich_mk (v := v) hR' ⟨rfl, hR0⟩) nil_mem_mk
  obtain ⟨w, hw⟩ := hUr.exists_letter hU0
  obtain ⟨rfl, -⟩ : w = v ∧ [] ∈ R := hU hw
  refine ⟨RichTrees.quot U w, fun t ht ↦ (hU ht : w = w ∧ t ∈ R).2, hUr.quot w, hw,
    hJ.mono ?_ hUJ⟩
  rintro _ ⟨x, hx, rfl⟩
  exact hUr.cons_mem_body.mpr hx

theorem DenseBelow.res (h : DenseBelow κ J T) (hJ : IsSmall J) (hT : Rich κ T) (hs : s ∈ T) :
    DenseBelow κ (fun S ↦ J (app s '' S)) (res T s) := by
  induction s generalizing T J with
  | nil => simpa only [app, image_id', res_nil] using h
  | cons v s ih =>
    have h1 := ih (h.quot hJ (hT.nil hs) v) (hJ.image _) (hT.quot v) hs
    simpa only [app, image_image, res_cons] using h1

/-- Around a finite set of nodes a rich tree can be thinned to a tree with a small set of
branches. -/
theorem DenseBelow.exists_graft (h : DenseBelow κ J T) (hJ : IsSmall J) (hT : Rich κ T)
    {Ψ : Set Word} (hf : Ψ.Finite) (hΨ : Ψ ⊆ T) :
    ∃ R ⊆ T, Rich κ R ∧ Ψ ⊆ R ∧ J (body R) := by
  have h1 (r : Word) (hr : r ∈ Ψ) :
      ∃ U ⊆ RichTrees.res T r, Rich κ U ∧ [] ∈ U ∧ J (app r '' body U) :=
    h.res hJ hT (hΨ hr) _ subset_rfl (hT.res r)
      (by simpa only [mem_res, List.append_nil] using hΨ hr)
  choose! U hU hUr hU0 hUJ using h1
  obtain ⟨R, hRT, hR, hΨR, hb⟩ := RichTrees.exists_graft hT hf hΨ
    fun r hr ↦ ⟨hUr r hr, hU0 r hr, hU r hr⟩
  have := hf.countable.to_subtype
  refine ⟨R, hRT, hR, hΨR, hJ.mono (fun x hx ↦ ?_)
    (hJ.countable_iUnion fun r : Ψ ↦ hUJ r r.property)⟩
  obtain ⟨r, hr, y, hy, rfl⟩ := hb x hx
  exact mem_iUnion.mpr ⟨⟨r, hr⟩, mem_image_of_mem _ hy⟩

theorem mem_body_mk {R : Letter → Set Word} {x : Point} (h : x ∈ body (mk R)) :
    tail x ∈ body (R (x 0)) := fun n ↦ h (n + 1)

theorem body_mk_small (hJ : IsSmall J) {R : Letter → Set Word}
    (h : ∀ v, J (cons v '' body (R v))) : J (body (mk R)) := by
  have : Countable Letter := inferInstanceAs (Countable (Option ℕ))
  refine hJ.mono (fun x hx ↦ ?_) (hJ.countable_iUnion h)
  exact mem_iUnion.mpr ⟨x 0, tail x, mem_body_mk hx, cons_tail x⟩

/-- Thinning to a small set of branches. -/
theorem exists_small {F : Frame} (h : Fits κ F T) (hF : F ≠ absent) (hJ : IsSmall J)
    (hd : DenseBelow κ J T) : ∃ T' ⊆ T, Fits κ F T' ∧ J (body T') := by
  induction F generalizing T J with
  | absent => exact (hF rfl).elim
  | leaf =>
    obtain ⟨U, hU, hr, h0, hUJ⟩ := hd T subset_rfl h.1 h.2
    exact ⟨U, hU, ⟨hr, h0⟩, hUJ⟩
  | branch k C I hC hI =>
    have hd' := hd.quot hJ h.1.2
    have h0 (v : Letter) : J (cons v '' body (∅ : Set Word)) := by
      refine hJ.mono ?_ hJ.empty
      rintro _ ⟨x, hx, -⟩
      exact (hx 0).elim
    obtain ⟨R, hRT, hR, hRJ, -⟩ := h.branch_step (Q := fun v R ↦ J (cons v '' body R)) h0
      (fun hIa ↦ hI h.2.1 hIa (hJ.image _) (hd' ∞))
      fun i hCi ↦ hC i (h.2.2.1 i) hCi (hJ.image _) (hd' _)
    exact ⟨_, hRT, hR, body_mk_small hJ hRJ⟩
  | good k C I hC hI =>
    have hd' := hd.quot hJ h.1.2
    have h0 (v : Letter) : J (cons v '' body (∅ : Set Word)) := by
      refine hJ.mono ?_ hJ.empty
      rintro _ ⟨x, hx, -⟩
      exact (hx 0).elim
    obtain ⟨R₀, hR₀, hF₀, hJ₀⟩ := hI h.2.1 h.2.2.2.2.1 (hJ.image _) (hd' ∞)
    obtain ⟨R, hRT, hR, hRJ, -⟩ := h.good_step hR₀ hF₀ isOpen_univ (fun _ _ ↦ mem_univ _)
      (Q := fun a R ↦ J (cons a '' body R)) (P := fun _ _ ↦ True) (fun a ↦ h0 a)
      (fun _ ↦ trivial) (fun i hCi ↦ hC i (h.2.2.1 i) hCi (hJ.image _) (hd' _))
      (fun a ha haT ↦ by
        obtain ⟨R, hR, hr, hn, hq⟩ := (hd' a).exists_graft (hJ.image _) (h.1.1.quot _)
          (nodes_finite I) (h.2.2.2.2.2.2 a ha haT)
        exact ⟨R, hR, hr, .inr hn, fun _ ↦ hn h.2.2.2.2.1, hq⟩)
      (.of_forall fun a _ Ψ hf hΨ _ ↦ by
        obtain ⟨R, hR, hr, hn, hq⟩ :=
          (hd' a).exists_graft (hJ.image _) (h.1.1.quot _) hf hΨ
        exact ⟨R, hR, hr, hn, hq, trivial⟩)
    refine ⟨_, hRT, hR, body_mk_small hJ fun v ↦ ?_⟩
    induction v using OnePoint.rec with
    | infty => exact hJ₀
    | coe a => exact hRJ a

/-! ### Closures of sets of branches -/

/-- The closure of the set of branches of an assembled tree. -/
theorem closure_mk_subset (hV : IsOpen V) {R : Letter → Set Word} {W : Set Point}
    (hW : IsClosed W) (hRW : body (R ∞) ⊆ W) (hWV : ∀ y ∈ W, cons ∞ y ∈ V)
    (h1 : ∀ a : ℕ, closure (body (R a)) ⊆ cons a ⁻¹' V)
    (h2 : ∀ᶠ a : ℕ in atTop, body (R a) ⊆ W) (h3 : IsCompact W) :
    closure (body (mk R)) ⊆ V := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h2.and (eventually_cons h3 hV hWV))
  let A : Set Letter := (fun a : ℕ ↦ (a : Letter)) '' Iio N
  have hA : IsOpen A := by
    have : A = ⋃ a ∈ Iio N, {(a : Letter)} := by simp only [image_eq_iUnion, mem_Iio, A]
    rw [this]
    exact isOpen_biUnion fun a _ ↦ isOpen_letter a
  let Z : Set Point := (⋃ a ∈ Iio N, {x | x 0 = (a : Letter)} ∩ tail ⁻¹' closure (body (R a))) ∪
    ({x | x 0 ∈ Aᶜ} ∩ tail ⁻¹' W)
  have hZ : IsClosed Z := by
    refine ((finite_Iio N).isClosed_biUnion fun a _ ↦ ?_).union ?_
    · exact (isClosed_singleton.preimage (continuous_apply 0)).inter
        (isClosed_closure.preimage continuous_tail)
    · exact (hA.isClosed_compl.preimage (continuous_apply 0)).inter (hW.preimage continuous_tail)
  refine (closure_minimal (fun x hx ↦ ?_) hZ).trans fun x hx ↦ ?_
  · have h4 := mem_body_mk hx
    by_cases hxA : x 0 ∈ A
    · obtain ⟨a, ha, hax⟩ := hxA
      refine .inl (mem_iUnion₂.mpr ⟨a, ha, hax.symm, subset_closure ?_⟩)
      exact (congrArg (fun v ↦ tail x ∈ body (R v)) hax).mpr h4
    · refine .inr ⟨hxA, ?_⟩
      induction hv : x 0 using OnePoint.rec with
      | infty => exact hRW (hv ▸ h4)
      | coe a =>
        have ha : N ≤ a := not_lt.mp fun h ↦ hxA (hv ▸ mem_image_of_mem _ h)
        exact (hN a ha).1 (hv ▸ h4)
  · rw [← cons_tail x]
    rcases hx with hx | ⟨hxA, hx⟩
    · obtain ⟨a, -, hax, hx⟩ := mem_iUnion₂.mp hx
      rw [hax]
      exact h1 a hx
    · induction hv : x 0 using OnePoint.rec with
      | infty => exact hWV _ hx
      | coe a =>
        have ha : N ≤ a := not_lt.mp fun h ↦ hxA (hv ▸ mem_image_of_mem _ h)
        exact (hN a ha).2 _ hx

/-- Around a finite set of nodes the cylinders of which are contained in a set, a rich tree can be
thinned to a tree with all branches in these cylinders. -/
theorem exists_graft_cylinders (hT : Rich κ T) {Ψ : Set Word} (hf : Ψ.Finite) (hΨ : Ψ ⊆ T) :
    ∃ R ⊆ T, Rich κ R ∧ Ψ ⊆ R ∧ body R ⊆ ⋃ r ∈ Ψ, range (app r) := by
  obtain ⟨R, hRT, hR, hΨR, hb⟩ := exists_graft hT hf hΨ (U := res T)
    fun r hr ↦ ⟨hT.res r, by simpa only [mem_res, List.append_nil] using hΨ hr, subset_rfl⟩
  refine ⟨R, hRT, hR, hΨR, fun x hx ↦ ?_⟩
  obtain ⟨r, hr, y, -, rfl⟩ := hb x hx
  exact mem_iUnion₂.mpr ⟨r, hr, mem_range_self y⟩

/-- Around a finite set of nodes, a rich tree in which every node has an extension with its cylinder
in an open set can be thinned so that the closure of the set of branches is contained in the open
set. -/
theorem exists_graft_closure (hT : Rich κ T)
    (h : ∀ t ∈ T, ∃ s, t ++ s ∈ T ∧ ∀ y, app (t ++ s) y ∈ V)
    {Ψ : Set Word} (hf : Ψ.Finite) (hΨ : Ψ ⊆ T) :
    ∃ R ⊆ T, Rich κ R ∧ Ψ ⊆ R ∧ closure (body R) ⊆ V := by
  choose! f hf1 hf2 using h
  obtain ⟨R, hRT, hR, hΨR, hb⟩ := exists_graft_cylinders hT (hf.image fun t ↦ t ++ f t) <| by
    rintro _ ⟨t, ht, rfl⟩
    exact hf1 t (hΨ ht)
  refine ⟨R, hRT, hR, fun t ht ↦ hR.pre t (f t) (hΨR (mem_image_of_mem _ ht)), ?_⟩
  refine (closure_minimal hb ((hf.image _).isClosed_biUnion fun r _ ↦
    (isCompact_range (continuous_app r)).isClosed)).trans (iUnion₂_subset ?_)
  rintro _ ⟨t, ht, rfl⟩ _ ⟨y, rfl⟩
  exact hf2 t (hΨ ht) y

theorem body_empty : body (∅ : Set Word) = ∅ :=
  eq_empty_of_forall_notMem fun _ hx ↦ (hx 0).elim

/-- Thinning to a set of branches with closure in an open set. -/
theorem exists_closure {F : Frame} (h : Fits κ F T) (hF : F ≠ absent) (hV : IsOpen V)
    (hd : ∀ t ∈ T, ∃ s, t ++ s ∈ T ∧ ∀ y, app (t ++ s) y ∈ V) :
    ∃ T' ⊆ T, Fits κ F T' ∧ closure (body T') ⊆ V := by
  have h0 (V : Set Point) : closure (body (∅ : Set Word)) ⊆ V := by
    rw [body_empty, closure_empty]
    exact empty_subset _
  have hV' (v : Letter) := hV.preimage (continuous_cons_right v)
  have hd' (v : Letter) : ∀ t ∈ quot T v, ∃ s, t ++ s ∈ quot T v ∧
      ∀ y, app (t ++ s) y ∈ cons v ⁻¹' V := fun t ht ↦ hd (v :: t) ht
  induction F generalizing T V with
  | absent => exact (hF rfl).elim
  | leaf =>
    obtain ⟨R, hRT, hR, hΨ, hRV⟩ := exists_graft_closure h.1 hd (finite_singleton [])
      (singleton_subset_iff.mpr h.2)
    exact ⟨R, hRT, ⟨hR, hΨ rfl⟩, hRV⟩
  | branch k C I hC hI =>
    obtain ⟨R, hRT, hR, hRV, hRk⟩ :=
      h.branch_step (Q := fun v R ↦ closure (body R) ⊆ cons v ⁻¹' V) (fun _ ↦ h0 _)
      (fun hIa ↦ hI h.2.1 hIa (hV' _) (hd' _) (fun _ ↦ (hV' _).preimage (continuous_cons_right _))
        fun w t ht ↦ hd' _ (w :: t) ht)
      fun i hCi ↦ hC i (h.2.2.1 i) hCi (hV' _) (hd' _)
        (fun _ ↦ (hV' _).preimage (continuous_cons_right _)) fun w t ht ↦ hd' _ (w :: t) ht
    refine ⟨_, hRT, hR, closure_mk_subset hV isClosed_closure subset_closure (hRV ∞)
      (fun a ↦ hRV a) ?_ isClosed_closure.isCompact⟩
    filter_upwards [eventually_ge_atTop k] with a ha
    rw [hRk a ha, body_empty]
    exact empty_subset _
  | good k C I hC hI =>
    obtain ⟨R₀, hR₀, hF₀, hV₀⟩ := hI h.2.1 h.2.2.2.2.1 (hV' ∞) (hd' ∞)
      (fun _ ↦ (hV' _).preimage (continuous_cons_right _)) fun w t ht ↦ hd' _ (w :: t) ht
    obtain ⟨W, hWo, hRW, hWV⟩ := normal_exists_closure_subset isClosed_closure (hV' ∞) hV₀
    have hW := (isClosed_closure (s := W)).isCompact
    obtain ⟨R, hRT, hR, hRV, hRP⟩ := h.good_step hR₀ hF₀ (hWo.preimage continuous_tail)
      (fun y hy ↦ hRW (subset_closure hy))
      (Q := fun a R ↦ closure (body R) ⊆ cons a ⁻¹' V) (P := fun a R ↦ body R ⊆ closure W)
      (fun a ↦ h0 _) (fun a ↦ subset_closure.trans (h0 _))
      (fun i hCi ↦ hC i (h.2.2.1 i) hCi (hV' _) (hd' _)
        (fun _ ↦ (hV' _).preimage (continuous_cons_right _)) fun w t ht ↦ hd' _ (w :: t) ht)
      (fun a ha haT ↦ by
        obtain ⟨R, hR, hr, hn, hq⟩ := exists_graft_closure (h.1.1.quot _) (hd' a)
          (nodes_finite I) (h.2.2.2.2.2.2 a ha haT)
        exact ⟨R, hR, hr, .inr hn, fun _ ↦ hn h.2.2.2.2.1, hq⟩)
      (by
        filter_upwards [eventually_cons hW hV hWV] with a ha _ Ψ hf hΨ hΨW
        obtain ⟨R, hR, hr, hn, hb⟩ := exists_graft_cylinders (h.1.1.quot _) hf hΨ
        have hRW : body R ⊆ W := hb.trans <| iUnion₂_subset fun r hr ↦ by
          rintro _ ⟨y, rfl⟩
          exact hΨW r hr y
        exact ⟨R, hR, hr, hn, (closure_mono hRW).trans ha, hRW.trans subset_closure⟩)
    exact ⟨_, hRT, hR, closure_mk_subset hV isClosed_closure
      ((subset_closure.trans hRW).trans subset_closure) hWV hRV hRP hW⟩

/-! ### Branches in open sets -/

/-- Thinning to a set of branches in one of a sequence of open sets. -/
theorem exists_open {F : Frame} (h : Fits false F T) (hF : F ≠ absent) {U : ℕ → Set Point}
    (hU : ∀ m, IsOpen (U m)) (hT : ∀ x ∈ body T, ∀ᶠ m in atTop, x ∈ U m) :
    ∀ᶠ m in atTop, ∃ T' ⊆ T, Fits false F T' ∧ body T' ⊆ U m := by
  have hU' (v : Letter) (m) := (hU m).preimage (continuous_cons_right v)
  have hT' (v : Letter) (hr : Rich false T) : ∀ x ∈ body (quot T v), ∀ᶠ m in atTop,
      x ∈ cons v ⁻¹' U m := fun x hx ↦ hT _ (hr.cons_mem_body.mpr hx)
  have hmk (R : Letter → Set Word) (m : ℕ) (h : ∀ v, body (R v) ⊆ cons v ⁻¹' U m) :
      body (mk R) ⊆ U m := fun x hx ↦ cons_tail x ▸ h (x 0) (mem_body_mk hx)
  have h0 (V : Set Point) : body (∅ : Set Word) ⊆ V := body_empty ▸ empty_subset _
  induction F generalizing T U with
  | absent => exact (hF rfl).elim
  | leaf =>
    obtain ⟨x, hx⟩ := h.1.exists_mem_body h.2
    filter_upwards [hT x hx] with m hm
    obtain ⟨j, hj⟩ := exists_cylinder (hU m) hm
    obtain ⟨R, hRT, hR, hΨ, hb⟩ := exists_graft_cylinders h.1 (finite_singleton (pre x j))
      (singleton_subset_iff.mpr (hx j))
    refine ⟨R, hRT, ⟨hR, hR.nil (hΨ rfl)⟩, hb.trans (iUnion₂_subset ?_)⟩
    rintro _ rfl _ ⟨y, rfl⟩
    exact hj y
  | branch k C I hC hI =>
    have h1 : ∀ᶠ m in atTop, I ≠ absent →
        ∃ T' ⊆ quot T ∞, Fits false I T' ∧ body T' ⊆ cons ∞ ⁻¹' U m := by
      by_cases hIa : I = absent
      · exact .of_forall fun m h ↦ (h hIa).elim
      · refine (hI h.2.1 hIa (hU' ∞) (hT' ∞ h.1.1)
          (fun v m ↦ (hU' _ m).preimage (continuous_cons_right v))
          (fun v hr x hx ↦ hT' ∞ h.1.1 _ (hr.cons_mem_body.mpr hx))
          fun R m h x hx ↦ ?_).mono fun m hm _ ↦ hm
        have := h (x 0) (mem_body_mk hx)
        rwa [mem_preimage, cons_tail] at this
    have h2 : ∀ᶠ m in atTop, ∀ i : Fin k, C i ≠ absent → ∃ T' ⊆ quot T ((i : ℕ) : Letter),
        Fits false (C i) T' ∧ body T' ⊆ cons ((i : ℕ) : Letter) ⁻¹' U m := by
      refine eventually_all.mpr fun i ↦ ?_
      by_cases hCi : C i = absent
      · exact .of_forall fun m h ↦ (h hCi).elim
      · refine (hC i (h.2.2.1 i) hCi (hU' _) (hT' _ h.1.1)
          (fun v m ↦ (hU' _ m).preimage (continuous_cons_right v))
          (fun v hr x hx ↦ hT' _ h.1.1 _ (hr.cons_mem_body.mpr hx))
          fun R m h x hx ↦ ?_).mono fun m hm _ ↦ hm
        have := h (x 0) (mem_body_mk hx)
        rwa [mem_preimage, cons_tail] at this
    filter_upwards [h1, h2] with m h1 h2
    obtain ⟨R, hRT, hR, hRV, -⟩ :=
      h.branch_step (Q := fun v R ↦ body R ⊆ cons v ⁻¹' U m) (fun _ ↦ h0 _) h1 h2
    exact ⟨_, hRT, hR, hmk R m hRV⟩
  | good k C I hC hI =>
    have h1 : ∀ᶠ m in atTop, ∃ T' ⊆ quot T ∞, Fits false I T' ∧ body T' ⊆ cons ∞ ⁻¹' U m := by
      refine hI h.2.1 h.2.2.2.2.1 (hU' ∞) (hT' ∞ h.1.1)
        (fun v m ↦ (hU' _ m).preimage (continuous_cons_right v))
        (fun v hr x hx ↦ hT' ∞ h.1.1 _ (hr.cons_mem_body.mpr hx)) fun R m h x hx ↦ ?_
      have := h (x 0) (mem_body_mk hx)
      rwa [mem_preimage, cons_tail] at this
    have h2 : ∀ᶠ m in atTop, ∀ i : Fin k, C i ≠ absent → ∃ T' ⊆ quot T ((i : ℕ) : Letter),
        Fits false (C i) T' ∧ body T' ⊆ cons ((i : ℕ) : Letter) ⁻¹' U m := by
      refine eventually_all.mpr fun i ↦ ?_
      by_cases hCi : C i = absent
      · exact .of_forall fun m h ↦ (h hCi).elim
      · refine (hC i (h.2.2.1 i) hCi (hU' _) (hT' _ h.1.1)
          (fun v m ↦ (hU' _ m).preimage (continuous_cons_right v))
          (fun v hr x hx ↦ hT' _ h.1.1 _ (hr.cons_mem_body.mpr hx))
          fun R m h x hx ↦ ?_).mono fun m hm _ ↦ hm
        have := h (x 0) (mem_body_mk hx)
        rwa [mem_preimage, cons_tail] at this
    filter_upwards [h1, h2] with m h1 h2
    obtain ⟨R₀, hR₀, hF₀, hV₀⟩ := h1
    obtain ⟨R, hRT, hR, hRV, -⟩ := h.good_step hR₀ hF₀ (hU m) (fun y hy ↦ hV₀ hy)
      (Q := fun a R ↦ body R ⊆ cons a ⁻¹' U m) (P := fun _ _ ↦ True) (fun _ ↦ h0 _)
      (fun _ ↦ trivial) h2
      (fun a _ _ ↦ ⟨∅, empty_subset _, .empty, .inl rfl, fun h ↦ Bool.noConfusion h, h0 _⟩)
      (.of_forall fun a _ Ψ hf hΨ hΨU ↦ by
        obtain ⟨R, hR, hr, hn, hb⟩ := exists_graft_cylinders (h.1.1.quot _) hf hΨ
        refine ⟨R, hR, hr, hn, hb.trans (iUnion₂_subset fun r hr ↦ ?_), trivial⟩
        rintro _ ⟨y, rfl⟩
        exact hΨU r hr y)
    refine ⟨_, hRT, hR, hmk _ m fun v ↦ ?_⟩
    induction v using OnePoint.rec with
    | infty => exact hV₀
    | coe a => exact hRV a

end TopologyByExample.RichTrees
