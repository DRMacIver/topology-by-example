/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
import TopologyByExample.Spaces.SparseTwin012
import Mathlib.Order.GameAdd
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# A space which maps continuously onto its function space

We construct a nonempty Tychonoff space `X` with a continuous surjection onto `C_p(X)`. The space is
a well-ordered set `I` of the cardinality `𝔠` of the continuum with the topology induced by a map
`ψ` into a power of the line. Every point `γ` codes a countable set of coordinates and a
continuous function of these coordinates, that is, a function `F γ` on `X`, and the numbers `F γ β`
are half of the coordinates of `γ`. They are defined by a recursion along pairs in which one entry
decreases. The other half of the coordinates is used to prescribe all values on countable sets
of points and the values of points at countably many coordinates. So `ψ` maps `X` onto each
countable subproduct, and every continuous function on `X` is a continuous function of
countably many coordinates, which is coded by a point.

This answers a question from Tkachuk's problem book.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OntoOwnFunctionSpace

open TkachukCpOpenProblems

/-! ### Functions of countably many coordinates -/

section Factor

variable {X J : Type} [TopologicalSpace X] {ψ : X → J → ℝ}

private theorem mem_closure_of_mem (hψ : IsInducing ψ) (hd : DenseRange ψ) {f : X → ℝ}
    (hf : Continuous f) {O : Set (J → ℝ)} (hO : IsOpen O) {V : Set ℝ} (hV : ψ ⁻¹' O = f ⁻¹' V)
    {x : X} (hx : ψ x ∈ closure O) : f x ∈ closure V := by
  by_contra h
  obtain ⟨W, hW, hWV⟩ := hψ.isOpen_iff.1 (isClosed_closure.isOpen_compl.preimage hf)
  have hxW : ψ x ∈ W := by
    rw [← mem_preimage, hWV]
    exact h
  obtain ⟨y, hy⟩ := hd.exists_mem_open (hW.inter hO) (mem_closure_iff.1 hx W hW hxW)
  have h1 : y ∈ f ⁻¹' (closure V)ᶜ := hWV ▸ hy.1
  have h2 : y ∈ f ⁻¹' V := hV ▸ hy.2
  exact h1 (subset_closure h2)

/-- If `X` maps onto all countable subproducts, then every continuous function on `X` is a
continuous function of countably many coordinates. -/
private theorem exists_factor [Nonempty J] (hψ : IsInducing ψ)
    (hs : ∀ C : Set J, C.Countable → ∀ a : J → ℝ, ∃ x, ∀ k ∈ C, ψ x k = a k) {f : X → ℝ}
    (hf : Continuous f) :
    ∃ (c : ℕ → J) (g : C(ℕ → ℝ, ℝ)), ∀ x, f x = g fun n ↦ ψ x (c n) := by
  classical
  have hd : DenseRange ψ := by
    refine dense_iff_inter_open.2 fun U hU ⟨z, hz⟩ ↦ ?_
    obtain ⟨S, u, hu, hSU⟩ := isOpen_pi_iff.1 hU z hz
    obtain ⟨x, hx⟩ := hs S S.finite_toSet.countable z
    exact ⟨ψ x, hSU fun k hk ↦ by rw [hx k hk]; exact (hu k hk).2, x, rfl⟩
  let ℬ := TopologicalSpace.countableBasis ℝ
  have hℬ := TopologicalSpace.isBasis_countableBasis ℝ
  have : Countable ℬ := (TopologicalSpace.countable_countableBasis ℝ).to_subtype
  choose O hO hOV using fun V : ℬ ↦ hψ.isOpen_iff.1 ((hℬ.isOpen V.property).preimage hf)
  choose D hD hDO using fun V : ℬ ↦ Solutions.TbeOp0838.support_open (hO V)
  obtain ⟨c, hc⟩ : ∃ c : ℕ → J, insert (Classical.arbitrary J) (⋃ V, D V) = range c :=
    ((countable_iUnion hD).insert _).exists_eq_range (insert_nonempty _ _)
  -- the values near the value at `x` are taken at points which agree with a point near `x`
  have key {x : X} {V : ℬ} {z : J → ℝ} (hz : z ∈ O V) (h : ∀ k ∈ range c, ψ x k = z k) :
      f x ∈ closure V.val :=
    mem_closure_of_mem hψ hd hf (hO V) (hOV V) (hDO V z hz (ψ x) fun k hk ↦
      h k (hc ▸ mem_insert_of_mem _ (mem_iUnion.2 ⟨V, hk⟩)))
  have hnhds (r : ℝ) (W : Set ℝ) (hW : W ∈ 𝓝 r) : ∃ V : ℬ, r ∈ V.val ∧ closure V.val ⊆ W := by
    obtain ⟨W', hW', hc', hW'W⟩ := exists_mem_nhds_isClosed_subset hW
    obtain ⟨V, hV, hrV, hVW⟩ := hℬ.mem_nhds_iff.1 hW'
    exact ⟨⟨V, hV⟩, hrV, (closure_minimal hVW hc').trans hW'W⟩
  have heq {x x' : X} (h : ∀ k ∈ range c, ψ x k = ψ x' k) : f x = f x' := by
    by_contra hne
    obtain ⟨V, hxV, hV⟩ := hnhds (f x') {f x}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hne))
    have h1 : ψ x' ∈ O V := by
      rw [← mem_preimage, hOV V]
      exact hxV
    exact hV (key h1 h) rfl
  let n : J → ℕ := fun k ↦ if h : ∃ n, c n = k then h.choose else 0
  have hn (k : J) (hk : k ∈ range c) : c (n k) = k := by
    have hk : ∃ n, c n = k := hk
    simp only [n, dite_eq_left hk]
    exact hk.choose_spec
  choose p hp using fun y : ℕ → ℝ ↦ hs (range c) (countable_range c) fun k ↦ y (n k)
  have hcont : Continuous fun y ↦ f (p y) := by
    refine continuous_iff_continuousAt.2 fun y W hW ↦ ?_
    obtain ⟨V, hxV, hV⟩ := hnhds _ W hW
    have h1 : ψ (p y) ∈ O V := by
      rw [← mem_preimage, hOV V]
      exact hxV
    obtain ⟨S, u, hu, hSU⟩ := isOpen_pi_iff.1 (hO V) _ h1
    have h2 : ∀ᶠ y' : ℕ → ℝ in 𝓝 y, ∀ k ∈ S, k ∈ range c → y' (n k) ∈ u k := by
      refine (Filter.eventually_all_finset S).2 fun k hk ↦ ?_
      by_cases hkc : k ∈ range c
      · have h3 : y (n k) ∈ u k := hp y k hkc ▸ (hu k hk).2
        filter_upwards [((hu k hk).1.preimage (continuous_apply (n k))).mem_nhds h3] with y' hy' _
          using hy'
      · exact .of_forall fun _ h ↦ (hkc h).elim
    change ∀ᶠ y' in 𝓝 y, f (p y') ∈ W
    filter_upwards [h2] with y' hy'
    refine hV (key (z := (range c).piecewise (fun k ↦ y' (n k)) (ψ (p y))) (hSU fun k hk ↦ ?_)
      fun k hk ↦ ?_)
    · by_cases hkc : k ∈ range c
      · rw [piecewise_eq_of_mem _ _ _ hkc]
        exact hy' k hk hkc
      · rw [piecewise_eq_of_notMem _ _ _ hkc]
        exact (hu k hk).2
    · rw [piecewise_eq_of_mem _ _ _ hk]
      exact hp y' k hk
  refine ⟨c, ⟨_, hcont⟩, fun x ↦ heq fun k hk ↦ ?_⟩
  rw [hp _ k hk, hn k hk]

end Factor

/-! ### Codes -/

/-- The points of the space: a well-ordered set of the cardinality of the continuum. -/
abbrev I : Type := (𝔠 : Cardinal.{0}).ord.ToType

private theorem mk_I : #I = 𝔠 := mk_ord_toType _

/-- Codes of real functions on countable sets of points. -/
abbrev Partial : Type := (ℕ → I) × (ℕ → ℝ)

open Classical in
private noncomputable def value (p : Partial) (x : I) : ℝ :=
  if h : ∃ n, p.1 n = x then p.2 h.choose else 0

private theorem exists_partial {D : Set I} (hD : D.Countable) (hne : D.Nonempty) (a : I → ℝ) :
    ∃ p : Partial, range p.1 = D ∧ ∀ x ∈ D, value p x = a x := by
  obtain ⟨e, rfl⟩ := hD.exists_eq_range hne
  refine ⟨(e, a ∘ e), rfl, fun x hx ↦ ?_⟩
  have hx : ∃ n, e n = x := hx
  simp only [value, dite_eq_left hx, Function.comp_apply, hx.choose_spec]

/-- Codes of points: coordinates, a function of these coordinates, and free values. -/
abbrev Code : Type := (ℕ → I ⊕ I) × C(ℕ → ℝ, ℝ) × Partial

private theorem mk_seq_le {E : Type} (h : #E ≤ 𝔠) : #(ℕ → E) ≤ 𝔠 := by
  rw [mk_arrow, mk_nat, lift_id, lift_id]
  exact (power_le_power_right h).trans continuum_power_aleph0.le

private theorem mk_continuousMap : #C(ℕ → ℝ, ℝ) ≤ 𝔠 := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq (ℕ → ℝ)
  refine (mk_le_of_injective (f := fun (f : C(ℕ → ℝ, ℝ)) n ↦ f (u n)) fun f g h ↦ ?_).trans
    (mk_seq_le mk_real.le)
  exact ContinuousMap.coe_injective (hu.equalizer f.continuous g.continuous h)

private theorem mk_partial : #Partial ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact mul_le_of_le aleph0_le_continuum (mk_seq_le mk_I.le) (mk_seq_le mk_real.le)

private theorem mk_code : #Code ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id]
  refine mul_le_of_le aleph0_le_continuum (mk_seq_le ?_)
    (mul_le_of_le aleph0_le_continuum mk_continuousMap mk_partial)
  rw [mk_sum, lift_id, mk_I, continuum_add_self]

private theorem exists_surjective {E : Type} [Nonempty E] (h : #E ≤ 𝔠) :
    ∃ L : I → E, Function.Surjective L := by
  obtain ⟨e⟩ : Nonempty (E ↪ I) := by
    rw [← mk_I] at h
    exact (Cardinal.le_def _ _).1 h
  exact ⟨_, (Function.leftInverse_invFun e.injective).surjective⟩

private instance : Nonempty I := mk_ne_zero_iff.1 (by rw [mk_I]; exact continuum_ne_zero)

private theorem exists_bound {S : Set I} (hS : S.Countable) : ∃ x, ∀ y ∈ S, y < x := by
  refine not_isCofinal_iff.1 fun h ↦ ?_
  have h1 := Order.cof_le h
  rw [Ordinal.cof_toType] at h1
  exact (h1.trans hS.le_aleph0).not_gt Wallace.aleph0_lt_cof_continuum

/-- Every code is listed beyond every point. -/
private theorem exists_gt_code {L : I → Code × I} (hL : Function.Surjective L) (t : Code) (x : I) :
    ∃ y, x < y ∧ (L y).1 = t := by
  by_contra! h
  have hx : #(Iic x) < 𝔠 := by
    have h1 : #(Iio x) < 𝔠 := by
      have := Cardinal.mk_Iio_lt x (by rw [mk_I, Ordinal.type_toType])
      rwa [mk_I] at this
    rw [← insert_Iio]
    exact (mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum h1
      (one_lt_aleph0.trans_le aleph0_le_continuum)))
  have h2 : ∀ i : I, ∃ y : Iic x, L y = (t, i) := fun i ↦ by
    obtain ⟨y, hy⟩ := hL (t, i)
    exact ⟨⟨y, not_lt.1 fun hlt ↦ h y hlt (by rw [hy])⟩, hy⟩
  choose y hy using h2
  have hinj : Function.Injective y := fun i j hij ↦ by
    have := (hy i).symm.trans (hij ▸ hy j)
    exact congrArg Prod.snd this
  exact (mk_I ▸ mk_le_of_injective hinj).not_gt hx

/-! ### The space -/

section Space

variable (A : I → Partial) (L : I → Code × I)

open Classical in
/-- The free coordinates. -/
private noncomputable def free (γ j : I) : ℝ :=
  if γ ∈ range (A j).1 then value (A j) γ else value (L γ).1.2.2 j

open Classical in
/-- The value at `β` of the function which is coded by `γ`. -/
private noncomputable def fn (γ β : I) : ℝ :=
  Sym2.GameAdd.recursion (motive := fun _ _ ↦ ℝ) (wellFounded_lt (α := I)) (fun γ β rec ↦
    (L γ).1.2.1 fun n ↦ Sum.elim
      (fun δ ↦ if h : δ < γ then rec β δ (Sym2.GameAdd.snd_fst h) else 0) (free A L β)
        ((L γ).1.1 n)) γ β

/-- The coordinates of a point. -/
private noncomputable def coords (β : I) : I ⊕ I → ℝ := Sum.elim (fn A L β) (free A L β)

open Classical in
private theorem fn_eq (γ β : I) : fn A L γ β = (L γ).1.2.1 fun n ↦
    Sum.elim (fun δ ↦ if δ < γ then coords A L β (.inl δ) else 0)
      (fun j ↦ coords A L β (.inr j)) ((L γ).1.1 n) := by
  rw [fn, Sym2.GameAdd.recursion_eq]
  congr 1

/-- The set `I` with the topology induced by the coordinates. -/
private def Space (_ : I → Partial) (_ : I → Code × I) : Type := I

private noncomputable instance : TopologicalSpace (Space A L) := .induced (coords A L) inferInstance

private theorem isInducing_coords : IsInducing (X := Space A L) (coords A L) := ⟨rfl⟩

private theorem continuous_coord (k : I ⊕ I) :
    Continuous fun x : Space A L ↦ coords A L x k :=
  (continuous_apply k).comp (isInducing_coords A L).continuous

private theorem continuous_fn (γ : I) : Continuous fun x : Space A L ↦ fn A L γ x := by
  classical
  refine Continuous.congr (f := fun x : Space A L ↦ (L γ).1.2.1 fun n ↦
    Sum.elim (fun δ ↦ if δ < γ then coords A L x (.inl δ) else 0)
      (fun j ↦ coords A L x (.inr j)) ((L γ).1.1 n)) ?_ fun x ↦ (fn_eq A L γ x).symm
  refine (L γ).1.2.1.continuous.comp (continuous_pi fun n ↦ ?_)
  rcases (L γ).1.1 n with δ | j
  · by_cases h : δ < γ
    · simp only [Sum.elim_inl, ite_eq_left h]
      exact continuous_coord A L _
    · simp only [Sum.elim_inl, ite_eq_right h]
      exact continuous_const
  · exact continuous_coord A L (.inr j)

variable {A L}

/-- All values on countable sets of points are prescribed by some free coordinate. -/
private theorem exists_free (hA : Function.Surjective A) {D : Set I} (hD : D.Countable)
    (a : I → ℝ) : ∃ j, ∀ x ∈ D, coords A L x (.inr j) = a x := by
  obtain ⟨p, hp, hpa⟩ := exists_partial (hD.insert (Classical.arbitrary I)) (insert_nonempty _ _) a
  obtain ⟨j, rfl⟩ := hA p
  refine ⟨j, fun x hx ↦ ?_⟩
  have hx' := mem_insert_of_mem (Classical.arbitrary I) hx
  exact (ite_eq_left (hp ▸ hx')).trans (hpa x hx')

private theorem injective_coords (hA : Function.Surjective A) :
    Function.Injective (coords A L) := by
  classical
  intro x y h
  by_contra hne
  obtain ⟨j, hj⟩ := exists_free (L := L) hA
    (countable_insert.2 (countable_singleton y) : ({x, y} : Set I).Countable)
    fun z ↦ if z = x then 0 else 1
  have h1 := hj x (.inl rfl)
  have h2 := hj y (.inr rfl)
  rw [h, h2, ite_eq_right (Ne.symm hne), ite_eq_left rfl] at h1
  exact one_ne_zero h1

/-- The coordinates map the space onto each countable subproduct. -/
private theorem exists_coords (hA : Function.Surjective A) (hL : Function.Surjective L)
    (C : Set (I ⊕ I)) (hC : C.Countable) (a : I ⊕ I → ℝ) :
    ∃ x : Space A L, ∀ k ∈ C, coords A L x k = a k := by
  obtain ⟨j, hj⟩ := exists_free (L := L) hA (hC.preimage Sum.inl_injective) fun β ↦ a (.inl β)
  obtain ⟨p, hp, hpa⟩ := exists_partial ((hC.preimage Sum.inr_injective).insert
    (Classical.arbitrary I)) (insert_nonempty _ _) fun j ↦ a (.inr j)
  let t : Code := (fun _ ↦ .inr j, ⟨fun y ↦ y 0, continuous_apply 0⟩, p)
  obtain ⟨b, hb⟩ := exists_bound (S := ⋃ j ∈ Sum.inr ⁻¹' C, range (A j).1)
    ((hC.preimage Sum.inr_injective).biUnion fun _ _ ↦ countable_range _)
  obtain ⟨γ, hγ, ht⟩ := exists_gt_code hL t b
  refine ⟨γ, ?_⟩
  rintro (β | i) hk
  · change fn A L γ β = _
    rw [fn_eq, ht]
    exact hj β hk
  · have h1 : γ ∉ range (A i).1 := fun h ↦
      (hb γ (mem_iUnion₂.2 ⟨i, hk, h⟩)).not_gt hγ
    change free A L γ i = _
    rw [free, ite_eq_right h1, ht]
    exact hpa i (mem_insert_of_mem _ hk)

end Space

/-- **TBE-OP-3913**, positive answer. -/
theorem op3913 : NonemptySpaceMapsOntoOwnCp := by
  obtain ⟨A, hA⟩ := exists_surjective mk_partial
  obtain ⟨L, hL⟩ := exists_surjective (E := Code × I) (by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum mk_code mk_I.le)
  let φ : Space A L → CpSpace (Space A L) := fun γ ↦ ⟨fn A L γ, continuous_fn A L γ⟩
  have hφ : Continuous φ := (continuous_pi fun β ↦ continuous_coord A L (.inl β)).subtype_mk _
  refine ⟨Space A L, inferInstance, φ, ?_, inferInstanceAs (Nonempty I), hφ, fun f ↦ ?_⟩
  · have : IsEmbedding (X := Space A L) (coords A L) :=
      ⟨isInducing_coords A L, injective_coords hA⟩
    exact this.t35Space
  · obtain ⟨c, g, hg⟩ := exists_factor (isInducing_coords A L) (exists_coords hA hL) f.property
    obtain ⟨b, hb⟩ := exists_bound (S := {δ | Sum.inl δ ∈ range c})
      ((countable_range c).preimage Sum.inl_injective)
    obtain ⟨γ, hγ, ht⟩ := exists_gt_code hL (c, g, Classical.arbitrary Partial) b
    refine ⟨γ, Subtype.ext (funext fun x ↦ ?_)⟩
    change fn A L γ x = f.val x
    refine (fn_eq A L γ x).trans ?_
    rw [ht, hg x]
    refine congrArg g (funext fun n ↦ ?_)
    change Sum.elim _ _ (c n) = coords A L x (c n)
    rcases hcn : c n with δ | j
    · exact ite_eq_left ((hb δ ⟨n, hcn⟩).trans hγ)
    · rfl

end TopologyByExample.OpenProblems.Resolved.OntoOwnFunctionSpace

end
