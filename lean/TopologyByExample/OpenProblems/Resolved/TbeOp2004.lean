/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.TbeOp3972
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
public import TopologyByExample.OpenProblems.Resolved.Characters
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Compactness in sequentially complete totally minimal nilpotent groups

Every sequentially complete totally minimal nilpotent Hausdorff group is compact (TBE-OP-2004).
A countably compact totally minimal group has compact center, so it has a suitable set as soon as
its quotient by the center has one (TBE-OP-4193).

The argument has the following steps.

* A closed central subgroup of a minimal group is minimal. With the Prodanov–Stoyanov theorem and
  induction on the nilpotency class, a totally minimal nilpotent group is precompact, hence a dense
  subgroup of a compact group `K`.
* By total minimality the group meets every closed normal subgroup `D` of `K` in a dense subset of
  `D`. So a sequentially closed such group contains every metrizable closed normal subgroup of `K`.
* In a compact abelian group `A` every point is the limit of a sequence whose terms lie in
  metrizable closed subgroups. A `ℚ`-basis of `ℝ` containing `2π` gives endomorphisms of the
  circle with countable range which converge pointwise to the identity, and every character of
  the dual of `A` is evaluation at a point of `A`.
* Sequences which tend to the identity modulo a closed normal subgroup of a compact group can be
  corrected by elements of that subgroup so as to tend to the identity. This follows by Zorn's
  lemma, and lets the previous two steps climb the upper central series of `K`.

For TBE-OP-4193 the compactness of the center is combined with the lifting theorem for suitable
sets (TBE-OP-3972).

The research note for these problems attributes the precompactness of totally minimal nilpotent
groups and the abelian case of the first statement to the literature (Dikranjan and Megrelishvili,
*Minimality conditions in topological groups*). That survey was not consulted for this file, and
the proofs here do not rely on it. The construction of the compact completion adapts the one in
the proof of TBE-OP-0452.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology
open scoped Uniformity Pointwise Real IsMulCommutative
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2004

/-! ## Endomorphisms of the circle with countable range -/

/-- There are endomorphisms of the circle with countable range which converge pointwise to the
identity. -/
private theorem exists_circle_approx : ∃ g : ℕ → Circle →* Circle,
    (∀ n, (range (g n)).Countable) ∧ ∀ z, Tendsto (fun n ↦ g n z) atTop (𝓝 z) := by
  classical
  have h2π : (2 * π : ℝ) ≠ 0 := Real.two_pi_pos.ne'
  have hli : LinearIndepOn ℚ id ({2 * π} : Set ℝ) := LinearIndepOn.singleton h2π
  let B := Module.Basis.extend hli
  have hmem : (2 * π : ℝ) ∈ hli.extend (subset_univ _) := hli.subset_extend _ rfl
  have hB : B ⟨2 * π, hmem⟩ = 2 * π := Module.Basis.extend_apply_self hli _
  let r : ℕ → ℝ → ℚ := fun n t ↦ (⌊(n + 1 : ℝ) * (t / (2 * π))⌋ : ℚ) / (n + 1)
  let f : ℕ → ℝ →ₗ[ℚ] ℝ := fun n ↦ B.constr ℚ fun b ↦ r n (B b) • (2 * π : ℝ)
  have hfB (n : ℕ) (b) : f n (B b) = r n (B b) • (2 * π : ℝ) := B.constr_basis ℚ _ b
  have hf2π (n : ℕ) : f n (2 * π) = 2 * π := by
    have h := hfB n ⟨2 * π, hmem⟩
    rw [hB] at h
    rw [h]
    have : r n (2 * π) = 1 := by
      have h1 : ⌊(n + 1 : ℝ) * (2 * π / (2 * π))⌋ = (n + 1 : ℤ) := by
        rw [div_self h2π, mul_one]
        exact_mod_cast Int.floor_natCast (R := ℝ) (n + 1)
      simp only [r, h1]
      push_cast
      exact div_self (by positivity)
    rw [this, one_smul]
  have hexp (n : ℕ) (x : ℝ) (m : ℤ) :
      Circle.exp (f n (x + m * (2 * π))) = Circle.exp (f n x) := by
    have h1 : f n ((m : ℝ) * (2 * π)) = m * (2 * π) := by
      rw [← zsmul_eq_mul, map_zsmul, hf2π, zsmul_eq_mul]
    rw [map_add, h1]
    exact Circle.exp_eq_exp.2 ⟨m, rfl⟩
  have hmul (n : ℕ) (z w : Circle) : Circle.exp (f n (Complex.arg (z * w : Circle))) =
      Circle.exp (f n (Complex.arg z)) * Circle.exp (f n (Complex.arg w)) := by
    have h : Circle.exp (Complex.arg (z * w : Circle)) =
        Circle.exp (Complex.arg z + Complex.arg w) := by
      rw [Circle.exp_add, Circle.exp_arg, Circle.exp_arg, Circle.exp_arg]
    obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h
    rw [hm, hexp, map_add, Circle.exp_add]
  refine ⟨fun n ↦ MonoidHom.mk' (fun z ↦ Circle.exp (f n (Complex.arg z))) (hmul n),
    fun n ↦ ?_, fun z ↦ ?_⟩
  · have hr : ∀ x : ℝ, ∃ q : ℚ, q • (2 * π : ℝ) = f n x := by
      intro x
      have : LinearMap.range (f n) ≤ Submodule.span ℚ {(2 * π : ℝ)} := by
        rw [Module.Basis.constr_range, Submodule.span_le]
        rintro _ ⟨b, rfl⟩
        exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
      exact Submodule.mem_span_singleton.1 (this ⟨x, rfl⟩)
    refine (countable_range fun q : ℚ ↦ Circle.exp (q • (2 * π : ℝ))).mono ?_
    rintro _ ⟨w, rfl⟩
    obtain ⟨q, hq⟩ := hr (Complex.arg w)
    exact ⟨q, congrArg Circle.exp hq⟩
  · have hr (t : ℝ) : Tendsto (fun n ↦ (r n t : ℝ)) atTop (𝓝 (t / (2 * π))) := by
      set s := t / (2 * π) with hs
      have h0 : Tendsto (fun n : ℕ ↦ s - 1 / ((n : ℝ) + 1)) atTop (𝓝 s) := by
        simpa using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_sub s
      have hval (n : ℕ) : (r n t : ℝ) = (⌊((n : ℝ) + 1) * s⌋ : ℝ) / ((n : ℝ) + 1) := by
        simp only [r, ← hs]
        push_cast
        rfl
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le h0 tendsto_const_nhds (fun n ↦ ?_)
        fun n ↦ ?_
      · have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [hval, le_div_iff₀ hn, sub_mul, div_mul_cancel₀ _ hn.ne']
        have := Int.sub_one_lt_floor (((n : ℝ) + 1) * s)
        linarith
      · have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [hval, div_le_iff₀ hn, mul_comm s]
        exact Int.floor_le _
    have hf (x : ℝ) : Tendsto (fun n ↦ f n x) atTop (𝓝 x) := by
      have h1 (n : ℕ) : f n x = ∑ b ∈ (B.repr x).support,
          (B.repr x b : ℝ) * ((r n (B b) : ℝ) * (2 * π)) := by
        change B.constr ℚ _ x = _
        rw [B.constr_apply, Finsupp.sum]
        simp only [Rat.smul_def]
      have h2 : x = ∑ b ∈ (B.repr x).support, (B.repr x b : ℝ) * (B b / (2 * π) * (2 * π)) := by
        conv_lhs => rw [← B.linearCombination_repr x, Finsupp.linearCombination_apply, Finsupp.sum]
        exact Finset.sum_congr rfl fun b _ ↦ by rw [div_mul_cancel₀ _ h2π, Rat.smul_def]
      simp only [h1]
      conv_rhs => rw [h2]
      exact tendsto_finsetSum _ fun b _ ↦ ((hr (B b)).mul_const _).const_mul _
    have := (Circle.exp.continuous.tendsto _).comp (hf (Complex.arg z))
    rwa [Circle.exp_arg] at this

/-! ## Compact abelian groups -/

section Abelian

open TopologyByExample.OpenProblems.Resolved

variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A] [CompactSpace A]
  [T2Space A]

omit [IsTopologicalGroup A] [T2Space A] in
/-- Every character of the dual of a compact abelian group is evaluation at a point. -/
private theorem exists_eval (θ : Characters.chars A →* Circle) :
    ∃ a : A, ∀ χ : Characters.chars A, χ.val a = θ χ := by
  let X := Characters.chars A
  let ev : X →* ((X →* Circle) →* Circle) :=
    MonoidHom.mk' (fun χ ↦ MonoidHom.mk' (fun η ↦ η χ) fun _ _ ↦ rfl)
      fun χ ψ ↦ MonoidHom.ext fun η ↦ map_mul η χ ψ
  let _ : TopologicalSpace (X →* Circle) := Characters.topology ev.range
  have : IsTopologicalGroup (X →* Circle) := Characters.isTopologicalGroup_topology ev.range
  let e : (X →* Circle) → (X → Circle) := fun η χ ↦ η χ
  have hec : Continuous e :=
    continuous_pi fun χ ↦ Characters.continuous_of_mem ev.range ⟨χ, rfl⟩
  have hei : IsInducing e := by
    refine ⟨le_antisymm hec.le_induced ?_⟩
    let t := TopologicalSpace.induced e inferInstance
    refine (continuous_iff_le_induced (t₁ := t)).1 (continuous_pi fun γ ↦ ?_)
    obtain ⟨χ, hχ⟩ := γ.property
    have h1 : @Continuous (X →* Circle) (X → Circle) t _ e := continuous_induced_dom
    have h2 : (fun η : X →* Circle ↦ γ.val η) = fun η ↦ e η χ :=
      funext fun η ↦ by rw [← hχ]; rfl
    rw [h2]
    exact (continuous_apply χ).comp h1
  have hee : IsEmbedding e := ⟨hei, DFunLike.coe_injective⟩
  have : T2Space (X →* Circle) := hee.t2Space
  have hrange : IsClosed (range e) := by
    have : range e = {f | f 1 = 1} ∩ ⋂ χ, ⋂ ψ, {f : X → Circle | f (χ * ψ) = f χ * f ψ} := by
      ext f
      simp only [mem_range, mem_inter_iff, mem_ofPred_eq, mem_iInter]
      constructor
      · rintro ⟨η, rfl⟩
        exact ⟨map_one η, map_mul η⟩
      · rintro ⟨h1, h2⟩
        exact ⟨⟨⟨f, h1⟩, h2⟩, rfl⟩
    rw [this]
    exact (isClosed_eq (continuous_apply _) continuous_const).inter <|
      isClosed_iInter fun χ ↦ isClosed_iInter fun ψ ↦
        isClosed_eq (by fun_prop) (by fun_prop)
  have : CompactSpace (X →* Circle) :=
    (IsClosedEmbedding.mk hee hrange).compactSpace
  let Φ : A →* (X →* Circle) :=
    MonoidHom.mk' (fun a ↦ MonoidHom.mk' (fun χ : X ↦ χ.val a) fun _ _ ↦ rfl)
      fun a b ↦ MonoidHom.ext fun χ ↦ map_mul χ.val a b
  have hΦ : Continuous Φ := by
    rw [hei.continuous_iff]
    exact continuous_pi fun χ ↦ χ.property
  have hS : IsClosed (Φ.range : Set (X →* Circle)) := by
    rw [MonoidHom.coe_range]
    exact (isCompact_range hΦ).isClosed
  have hθ : θ ∈ Φ.range := by
    by_contra h
    obtain ⟨ψ, hψc, hψ1, hψθ⟩ := Characters.exists_char_of_notMem hS h
    have hψ : ψ ∈ Characters.chars (X →* Circle) := hψc
    rw [Characters.chars_topology] at hψ
    obtain ⟨χ, rfl⟩ := hψ
    have hχ : χ = 1 := Subtype.ext <| MonoidHom.ext fun a ↦ hψ1 (Φ a) ⟨a, rfl⟩
    exact hψθ (by rw [hχ, map_one]; rfl)
  obtain ⟨a, ha⟩ := hθ
  exact ⟨a, fun χ ↦ DFunLike.congr_fun ha χ⟩

/-- Every point of a compact abelian group is a limit of points of metrizable closed subgroups. -/
private theorem exists_metrizable_approx (x : A) : ∃ (a : ℕ → A) (M : ℕ → Subgroup A),
    Tendsto a atTop (𝓝 x) ∧
      ∀ n, a n ∈ M n ∧ IsClosed (M n : Set A) ∧ TopologicalSpace.MetrizableSpace (M n) := by
  obtain ⟨g, hgc, hg⟩ := exists_circle_approx
  have hsep (y : A) (hy : ∀ χ : Characters.chars A, χ.val y = 1) : y = 1 := by
    by_contra h
    obtain ⟨χ, hχ⟩ := Solutions.CompactAbelian.charsSeparate_of_compact A y h
    exact hχ (hy ⟨χ, χ.continuous⟩)
  let evx : Characters.chars A →* Circle :=
    MonoidHom.mk' (fun χ ↦ χ.val x) fun _ _ ↦ rfl
  choose a ha using fun n ↦ exists_eval ((g n).comp evx)
  refine ⟨a, fun n ↦ (Subgroup.zpowers (a n)).topologicalClosure, ?_, fun n ↦
    ⟨subset_closure (Subgroup.mem_zpowers _), Subgroup.isClosed_topologicalClosure _, ?_⟩⟩
  · let e : A → (Characters.chars A → Circle) := fun y χ ↦ χ.val y
    have hec : Continuous e := continuous_pi fun χ ↦ χ.property
    have hei : Injective e := fun y z h ↦ by
      refine div_eq_one.1 (hsep _ fun χ ↦ ?_)
      rw [map_div, show χ.val y = χ.val z from congrFun h χ, div_self']
    rw [(hec.isClosedEmbedding hei).isInducing.tendsto_nhds_iff, tendsto_pi_nhds]
    intro χ
    refine (hg (χ.val x)).congr fun n ↦ ?_
    exact (ha n χ).symm
  · set M := (Subgroup.zpowers (a n)).topologicalClosure with hM
    have : CompactSpace M :=
      isCompact_iff_compactSpace.1 (Subgroup.isClosed_topologicalClosure _).isCompact
    let R := range fun χ : Characters.chars A ↦ χ.val (a n)
    have hR : R.Countable := by
      refine (hgc n).mono ?_
      rintro _ ⟨χ, rfl⟩
      exact ⟨χ.val x, (ha n χ).symm⟩
    have : Countable R := hR.to_subtype
    choose χR hχR using fun r : R ↦ r.property
    let j : M → (R → Circle) := fun y r ↦ (χR r).val y.val
    have hjc : Continuous j :=
      continuous_pi fun r ↦ (show Continuous (χR r).val from (χR r).property).comp
        continuous_subtypeVal
    have hji : Injective j := by
      intro y z h
      refine Subtype.ext (div_eq_one.1 (hsep _ fun χ ↦ ?_))
      let r : R := ⟨χ.val (a n), χ, rfl⟩
      let δ : Characters.chars A := χ / χR r
      have hδ : δ.val (a n) = 1 := by
        change χ.val (a n) / (χR r).val (a n) = 1
        have h' : (χR r).val (a n) = χ.val (a n) := hχR r
        rw [h', div_self']
      have hker : M ≤ δ.val.ker := by
        refine Subgroup.topologicalClosure_minimal _ (Subgroup.zpowers_le.2 hδ) ?_
        exact isClosed_eq δ.property continuous_const
      have h1 (w : M) : χ.val w.val = (χR r).val w.val := div_eq_one.1 (hker w.property)
      rw [map_div, h1 y, h1 z, show (χR r).val y.val = (χR r).val z.val from congrFun h r,
        div_self']
    exact (hjc.isClosedEmbedding hji).isEmbedding.metrizableSpace

end Abelian

/-! ## Lifting convergent sequences in compact groups -/

section Lifting

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K]

/-- The sequence `z` tends to the identity modulo `L`. -/
private def TendstoMod (z : ℕ → K) (L : Subgroup K) : Prop :=
  ∀ U : Set K, IsOpen U → (1 : K) ∈ U → ∀ᶠ n in atTop, z n ∈ U * (L : Set K)

variable [CompactSpace K]

/-- An open symmetric invariant neighbourhood of the identity. -/
private structure Good (V : Set K) : Prop where
  isOpen : IsOpen V
  one_mem : (1 : K) ∈ V
  inv_mem : ∀ x ∈ V, x⁻¹ ∈ V
  conj_mem : ∀ x ∈ V, ∀ k : K, k * x * k⁻¹ ∈ V

private theorem exists_good {U : Set K} (hU : U ∈ 𝓝 (1 : K)) : ∃ V, Good V ∧ V ⊆ U := by
  obtain ⟨O, hOU, hO, h1⟩ := mem_nhds_iff.1 hU
  let S : Set (K × K) := {p | p.1 * p.2 * p.1⁻¹ ∈ O ∧ p.1 * p.2⁻¹ * p.1⁻¹ ∈ O}
  have hS : IsOpen S :=
    (hO.preimage (by fun_prop : Continuous fun p : K × K ↦ p.1 * p.2 * p.1⁻¹)).inter
      (hO.preimage (by fun_prop : Continuous fun p : K × K ↦ p.1 * p.2⁻¹ * p.1⁻¹))
  have hsub : (univ : Set K) ×ˢ ({1} : Set K) ⊆ S := by
    rintro ⟨k, y⟩ ⟨-, hy⟩
    obtain rfl : y = 1 := hy
    simpa [S] using h1
  obtain ⟨u, v, -, hv, hu, h1v, huv⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton hS hsub
  have h1v : (1 : K) ∈ v := h1v rfl
  let V : Set K := ⋃ k : K, (fun y ↦ k * y * k⁻¹) '' v ∪ (fun y ↦ k * y⁻¹ * k⁻¹) '' v
  have hmem (x : K) : x ∈ V ↔ ∃ k, ∃ y ∈ v, k * y * k⁻¹ = x ∨ k * y⁻¹ * k⁻¹ = x := by
    simp only [V, mem_iUnion, mem_union, mem_image]
    constructor
    · rintro ⟨k, ⟨y, hy, h⟩ | ⟨y, hy, h⟩⟩
      exacts [⟨k, y, hy, .inl h⟩, ⟨k, y, hy, .inr h⟩]
    · rintro ⟨k, y, hy, h | h⟩
      exacts [⟨k, .inl ⟨y, hy, h⟩⟩, ⟨k, .inr ⟨y, hy, h⟩⟩]
  refine ⟨V, ⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · refine isOpen_iUnion fun k ↦ IsOpen.union ?_ ?_
    · exact ((Homeomorph.mulLeft k).trans (Homeomorph.mulRight k⁻¹)).isOpenMap _ hv
    · exact (((Homeomorph.inv K).trans (Homeomorph.mulLeft k)).trans
        (Homeomorph.mulRight k⁻¹)).isOpenMap _ hv
  · exact (hmem 1).2 ⟨1, 1, h1v, .inl (by simp)⟩
  · intro x hx
    obtain ⟨k, y, hy, rfl | rfl⟩ := (hmem x).1 hx
    · exact (hmem _).2 ⟨k, y, hy, .inr (by group)⟩
    · exact (hmem _).2 ⟨k, y, hy, .inl (by group)⟩
  · intro x hx g
    obtain ⟨k, y, hy, rfl | rfl⟩ := (hmem x).1 hx
    · exact (hmem _).2 ⟨g * k, y, hy, .inl (by group)⟩
    · exact (hmem _).2 ⟨g * k, y, hy, .inr (by group)⟩
  · intro x hx
    obtain ⟨k, y, hy, rfl | rfl⟩ := (hmem x).1 hx
    · exact hOU (huv (mk_mem_prod (hu (mem_univ k)) hy)).1
    · exact hOU (huv (mk_mem_prod (hu (mem_univ k)) hy)).2

/-- A closed normal subgroup cut out by a sequence of neighbourhoods and avoiding a point. -/
private theorem exists_cut [T2Space K] {d : K} (hd : d ≠ 1) :
    ∃ (W : ℕ → Set K) (M : Subgroup K), (∀ n, Good (W n)) ∧ Antitone W ∧ M.Normal ∧
      IsClosed (M : Set K) ∧ d ∉ M ∧ (M : Set K) = ⋂ n, W n ∧ ∀ n, closure (W (n + 1)) ⊆ W n := by
  have hstep (V : {V : Set K // Good V}) :
      ∃ V' : {V : Set K // Good V}, V'.val * V'.val ⊆ V.val := by
    obtain ⟨N, hN, h1N, hNV⟩ := exists_open_nhds_one_mul_subset
      (V.property.isOpen.mem_nhds V.property.one_mem)
    obtain ⟨V', hV', hsub⟩ := exists_good (hN.mem_nhds h1N)
    exact ⟨⟨V', hV'⟩, (mul_subset_mul hsub hsub).trans hNV⟩
  choose s hs using hstep
  obtain ⟨V0, hV0, hV0d⟩ := exists_good (compl_singleton_mem_nhds hd.symm)
  let w : ℕ → {V : Set K // Good V} := fun n ↦ Nat.rec ⟨V0, hV0⟩ (fun _ V ↦ s V) n
  have hw (n : ℕ) : (w (n + 1)).val * (w (n + 1)).val ⊆ (w n).val := hs (w n)
  have hsub (n : ℕ) : (w (n + 1)).val ⊆ (w n).val := fun x hx ↦
    hw n (by simpa using mul_mem_mul hx (w (n + 1)).property.one_mem)
  have hcl (n : ℕ) : closure (w (n + 1)).val ⊆ (w n).val := by
    intro x hx
    have hV := (w (n + 1)).property
    have hnh : (fun y ↦ x⁻¹ * y) ⁻¹' (w (n + 1)).val ∈ 𝓝 x :=
      (hV.isOpen.preimage (continuous_const_mul x⁻¹)).mem_nhds (by simpa using hV.one_mem)
    obtain ⟨y, hy, hyV⟩ := mem_closure_iff_nhds.1 hx _ hnh
    refine hw n ?_
    have : y * (x⁻¹ * y)⁻¹ = x := by group
    exact this ▸ mul_mem_mul hyV (hV.inv_mem _ hy)
  let M : Subgroup K :=
    { carrier := ⋂ n, (w n).val
      one_mem' := mem_iInter.2 fun n ↦ (w n).property.one_mem
      mul_mem' := fun ha hb ↦ mem_iInter.2 fun n ↦
        hw n (mul_mem_mul (mem_iInter.1 ha (n + 1)) (mem_iInter.1 hb (n + 1)))
      inv_mem' := fun ha ↦ mem_iInter.2 fun n ↦
        (w n).property.inv_mem _ (mem_iInter.1 ha n) }
  refine ⟨fun n ↦ (w n).val, M, fun n ↦ (w n).property, antitone_nat_of_succ_le hsub,
    ⟨fun x hx k ↦ mem_iInter.2 fun n ↦ (w n).property.conj_mem x (mem_iInter.1 hx n) k⟩, ?_,
    fun h ↦ hV0d (mem_iInter.1 h 0) rfl, rfl, hcl⟩
  refine isClosed_of_closure_subset fun x hx ↦ mem_iInter.2 fun n ↦ hcl n ?_
  exact closure_mono (iInter_subset _ (n + 1)) hx

omit [Group K] [IsTopologicalGroup K] in
private theorem eventually_mem_of_clusterPt {z : ℕ → K} {O : Set K} (hO : IsOpen O)
    (h : ∀ c, MapClusterPt c atTop z → c ∈ O) : ∀ᶠ n in atTop, z n ∈ O := by
  by_contra hn
  have : NeBot (atTop ⊓ 𝓟 {n | z n ∉ O}) := frequently_mem_iff_neBot.1 (not_eventually.1 hn)
  have hle : map z (atTop ⊓ 𝓟 {n | z n ∉ O}) ≤ 𝓟 Oᶜ :=
    tendsto_principal.2 (eventually_inf_principal.2 (Eventually.of_forall fun _ h ↦ h))
  obtain ⟨c, hcO, hc⟩ := hO.isClosed_compl.isCompact hle
  exact hcO (h c (hc.mono (map_mono inf_le_left)))

variable [T2Space K]

/-- A sequence which tends to the identity modulo a closed normal subgroup of a compact group
can be corrected by elements of the subgroup so that it tends to the identity. -/
private theorem exists_lift (N : Subgroup K) [N.Normal] (hN : IsClosed (N : Set K)) (z : ℕ → K)
    (hz : TendstoMod z N) :
    ∃ d : ℕ → K, (∀ n, d n ∈ N) ∧ Tendsto (fun n ↦ z n * d n) atTop (𝓝 1) := by
  classical
  let P := {p : Subgroup K × (ℕ → K) // p.1.Normal ∧ IsClosed (p.1 : Set K) ∧ p.1 ≤ N ∧
    TendstoMod p.2 p.1 ∧ ∀ n, (z n)⁻¹ * p.2 n ∈ N}
  let _ : Preorder P :=
    { le := fun a b ↦ b.val.1 ≤ a.val.1 ∧ ∀ n, (a.val.2 n)⁻¹ * b.val.2 n ∈ a.val.1
      le_refl := fun a ↦ ⟨le_rfl, fun n ↦ by simp⟩
      le_trans := fun a b c hab hbc ↦ ⟨hbc.1.trans hab.1, fun n ↦ by
        have := mul_mem (hab.2 n) (hab.1 (hbc.2 n))
        simpa [mul_assoc] using this⟩ }
  have : Nonempty P := ⟨⟨(N, z), inferInstance, hN, le_rfl, hz, fun n ↦ by simp⟩⟩
  obtain ⟨m, hm⟩ : ∃ m : P, IsMax m := by
    refine zorn_le_nonempty fun C hC hne ↦ ?_
    have : Nonempty C := hne.to_subtype
    let L : Subgroup K := ⨅ c : C, c.val.val.1
    have hLc : (L : Set K) = ⋂ c : C, (c.val.val.1 : Set K) := Subgroup.coe_iInf
    have hLclosed : IsClosed (L : Set K) := hLc ▸ isClosed_iInter fun c ↦ c.val.property.2.1
    have hLnormal : L.Normal := Subgroup.normal_iInf_normal fun c ↦ c.val.property.1
    have hpair (a b : C) : ∃ c : C, a.val ≤ c.val ∧ b.val ≤ c.val := by
      rcases hC.total a.property b.property with h | h
      exacts [⟨b, h, le_rfl⟩, ⟨a, le_rfl, h⟩]
    let t : ℕ → C → Set K := fun n c ↦ {w | (c.val.val.2 n)⁻¹ * w ∈ c.val.val.1}
    have htc (n : ℕ) (c : C) : IsClosed (t n c) :=
      c.val.property.2.1.preimage (continuous_const_mul _)
    have ht (n : ℕ) : (⋂ c, t n c).Nonempty := by
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed (t n)
        (fun a b ↦ ?_) (fun c ↦ ⟨c.val.val.2 n, by simp [t]⟩) (fun c ↦ (htc n c).isCompact)
        (htc n)
      obtain ⟨c, hac, hbc⟩ := hpair a b
      have key (e : C) (he : e.val ≤ c.val) : t n c ⊆ t n e := by
        intro w hw
        have := mul_mem (he.2 n) (he.1 hw)
        simpa [t, mul_assoc] using this
      exact ⟨c, key a hac, key b hbc⟩
    choose w hw using ht
    have hwc (n : ℕ) (c : C) : (c.val.val.2 n)⁻¹ * w n ∈ c.val.val.1 := mem_iInter.1 (hw n) c
    have hconv : TendstoMod w L := by
      intro U hU h1
      obtain ⟨V, hV, h1V, hVU⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
      have hLV : (L : Set K) ⊆ V * (L : Set K) := subset_mul_right _ h1V
      obtain ⟨c, hc⟩ : ∃ c : C, Disjoint (V * (L : Set K))ᶜ (c.val.val.1 : Set K) := by
        refine (hV.mul_right.isClosed_compl.isCompact).elim_directed_family_closed
          (fun c : C ↦ (c.val.val.1 : Set K)) (fun c ↦ c.val.property.2.1) ?_ fun a b ↦ ?_
        · rw [← hLc]
          exact Set.disjoint_left.2 fun x hx hx' ↦ hx (hLV hx')
        · obtain ⟨c, hac, hbc⟩ := hpair a b
          exact ⟨c, hac.1, hbc.1⟩
      filter_upwards [c.val.property.2.2.2.1 V hV h1V] with n hn
      obtain ⟨v, hv, l, hl, hvl⟩ := mem_mul.1 hn
      have hl' : l * ((c.val.val.2 n)⁻¹ * w n) ∈ V * (L : Set K) := by
        by_contra h
        exact Set.disjoint_left.1 hc h (mul_mem hl (hwc n c))
      obtain ⟨v', hv', l', hl'', h'⟩ := mem_mul.1 hl'
      refine mem_mul.2 ⟨v * v', hVU (mul_mem_mul hv hv'), l', hl'', ?_⟩
      rw [mul_assoc, h', ← mul_assoc, hvl, mul_inv_cancel_left]
    obtain ⟨c0⟩ := (inferInstance : Nonempty C)
    have hwN (n : ℕ) : (z n)⁻¹ * w n ∈ N := by
      have := mul_mem (c0.val.property.2.2.2.2 n) (c0.val.property.2.2.1 (hwc n c0))
      simpa [mul_assoc] using this
    exact ⟨⟨(L, w), hLnormal, hLclosed, (iInf_le _ c0).trans c0.val.property.2.2.1, hconv, hwN⟩,
      fun c hc ↦ ⟨iInf_le (fun c : C ↦ c.val.val.1) ⟨c, hc⟩, fun n ↦ hwc n ⟨c, hc⟩⟩⟩
  obtain ⟨⟨L, y⟩, hLn, hLc, hLN, hLy, hyN⟩ := m
  suffices L = ⊥ by
    refine ⟨fun n ↦ (z n)⁻¹ * y n, hyN, ?_⟩
    simp only [mul_inv_cancel_left]
    refine tendsto_nhds.2 fun U hU h1 ↦ ?_
    refine (hLy U hU h1).mono fun n hn ↦ ?_
    simpa [this] using hn
  by_contra hne
  obtain ⟨d, hdL, hd1⟩ := L.ne_bot_iff_exists_ne_one.1 hne |>.elim fun d hd ↦
    (⟨d.val, d.property, fun h ↦ hd (Subtype.ext h)⟩ : ∃ d ∈ L, d ≠ 1)
  obtain ⟨W, M, hW, hanti, hMn, hMc, hdM, hMW, hcl⟩ := exists_cut hd1
  let L' := L ⊓ M
  have hL'n : L'.Normal := inferInstanceAs (L ⊓ M).Normal
  have hL'c : IsClosed (L' : Set K) := hLc.inter hMc
  let k : ℕ → ℕ := fun n ↦ Nat.findGreatest (fun j ↦ y n ∈ W j * (L : Set K)) n
  have he (n : ℕ) : ∃ e ∈ L, y n ∈ W (k n) * (L : Set K) → y n * e ∈ W (k n) := by
    by_cases h : y n ∈ W (k n) * (L : Set K)
    · obtain ⟨v, hv, l, hl, hvl⟩ := mem_mul.1 h
      refine ⟨l⁻¹, inv_mem hl, fun _ ↦ ?_⟩
      rwa [← hvl, mul_inv_cancel_right]
    · exact ⟨1, one_mem _, fun h' ↦ (h h').elim⟩
  choose e heL heW using he
  let y' : ℕ → K := fun n ↦ y n * e n
  have hy'L : TendstoMod y' L := by
    intro U hU h1
    refine (hLy U hU h1).mono fun n hn ↦ ?_
    obtain ⟨u, hu, l, hl, hul⟩ := mem_mul.1 hn
    exact mem_mul.2 ⟨u, hu, l * e n, mul_mem hl (heL n),
      (mul_assoc _ _ _).symm.trans (congrArg (· * e n) hul)⟩
  have hcluster (c : K) (hc : MapClusterPt c atTop y') : c ∈ L' := by
    refine ⟨?_, ?_⟩
    · by_contra hcL
      have hcont : Continuous fun p : K × K ↦ p.1⁻¹ * p.2 := by fun_prop
      have : (fun p : K × K ↦ p.1⁻¹ * p.2) ⁻¹' (L : Set K)ᶜ ∈ 𝓝 ((1 : K), c) :=
        (hLc.isOpen_compl.preimage hcont).mem_nhds (by simpa using hcL)
      obtain ⟨U, hU, O, hO, hUO⟩ := mem_nhds_prod_iff.1 this
      obtain ⟨U', hU'U, hU', h1U'⟩ := mem_nhds_iff.1 hU
      obtain ⟨n, hn, hn'⟩ := ((mapClusterPt_iff_frequently.1 hc O hO).and_eventually
        (hy'L U' hU' h1U')).exists
      obtain ⟨u, hu, l, hl, hul⟩ := mem_mul.1 hn'
      refine hUO (mk_mem_prod (hU'U hu) hn) ?_
      change u⁻¹ * y' n ∈ L
      rwa [← hul, inv_mul_cancel_left]
    · change c ∈ (M : Set K)
      rw [hMW]
      refine mem_iInter.2 fun j ↦ hcl j (mem_closure_iff_nhds.2 fun O hO ↦ ?_)
      have hev : ∀ᶠ n in atTop, y' n ∈ W (j + 1) := by
        filter_upwards [hLy _ (hW (j + 1)).isOpen (hW (j + 1)).one_mem,
          eventually_ge_atTop (j + 1)] with n hn hjn
        have h1 : j + 1 ≤ k n := Nat.le_findGreatest hjn hn
        have h2 : y n ∈ W (k n) * (L : Set K) := Nat.findGreatest_spec
          (P := fun j ↦ y n ∈ W j * (L : Set K)) hjn hn
        exact hanti h1 (heW n h2)
      obtain ⟨n, hn, hn'⟩ := ((mapClusterPt_iff_frequently.1 hc O hO).and_eventually hev).exists
      exact ⟨y' n, hn, hn'⟩
  have hy'L' : TendstoMod y' L' := fun U hU h1 ↦
    eventually_mem_of_clusterPt hU.mul_right fun c hc ↦ subset_mul_right _ h1 (hcluster c hc)
  have hy'N (n : ℕ) : (z n)⁻¹ * y' n ∈ N := by
    have := mul_mem (hyN n) (hLN (heL n))
    simpa only [y', mul_assoc] using this
  let b : P := ⟨(L', y'), hL'n, hL'c, inf_le_left.trans hLN, hy'L', hy'N⟩
  have hle : (⟨(L, y), hLn, hLc, hLN, hLy, hyN⟩ : P) ≤ b :=
    ⟨inf_le_left, fun n ↦ by simpa only [b, y', inv_mul_cancel_left] using heL n⟩
  exact hdM ((hm hle).1 hdL).2

/-- Lifting of a sequence converging in the quotient by a closed normal subgroup. -/
private theorem exists_lift_tendsto (N : Subgroup K) [N.Normal] (hN : IsClosed (N : Set K))
    (h : ℕ → K) (y : K)
    (hh : Tendsto (fun n ↦ (h n : K ⧸ N)) atTop (𝓝 (y : K ⧸ N))) :
    ∃ d : ℕ → K, (∀ n, d n ∈ N) ∧ Tendsto (fun n ↦ h n * d n) atTop (𝓝 y) := by
  have h1 : Tendsto (fun n ↦ ((y⁻¹ * h n : K) : K ⧸ N)) atTop (𝓝 1) := by
    have := (tendsto_const_nhds (x := (y : K ⧸ N)⁻¹)).mul hh
    rwa [inv_mul_cancel] at this
  have hz : TendstoMod (fun n ↦ y⁻¹ * h n) N := by
    intro U hU h1U
    have := h1.eventually_mem ((QuotientGroup.isOpenMap_coe U hU).mem_nhds ⟨1, h1U, rfl⟩)
    refine this.mono fun n ⟨u, hu, hun⟩ ↦ ?_
    exact mem_mul.2 ⟨u, hu, u⁻¹ * (y⁻¹ * h n), QuotientGroup.eq.1 hun, by group⟩
  obtain ⟨d, hdN, hd⟩ := exists_lift N hN _ hz
  refine ⟨d, hdN, ?_⟩
  have := hd.const_mul y
  rw [mul_one] at this
  refine this.congr fun n ↦ by group

/-- A sequentially closed subgroup of a compact group which is totally dense contains every
closed normal subgroup whose preimage it should: it climbs one step of the central series. -/
private theorem center_step (H : Subgroup K)
    (hdense : ∀ D : Subgroup K, D.Normal → IsClosed (D : Set K) →
      (D : Set K) ⊆ closure ((H : Set K) ∩ D))
    (hseq : ∀ (h : ℕ → K) (y : K), (∀ n, h n ∈ H) → Tendsto h atTop (𝓝 y) → y ∈ H)
    (N : Subgroup K) [N.Normal] (hN : IsClosed (N : Set K)) (hNH : N ≤ H)
    (x : K) (hx : (x : K ⧸ N) ∈ Subgroup.center (K ⧸ N)) : x ∈ H := by
  have := hN
  set A := Subgroup.center (K ⧸ N) with hA
  have hAc : IsClosed (A : Set (K ⧸ N)) := by
    have : (A : Set (K ⧸ N)) = ⋂ g : K ⧸ N, {a | g * a = a * g} := by
      ext a
      simp [hA, Subgroup.mem_center_iff]
    rw [this]
    exact isClosed_iInter fun g ↦ isClosed_eq (continuous_const_mul g) (continuous_mul_const g)
  have : CompactSpace A := isCompact_iff_compactSpace.1 hAc.isCompact
  have lift_mem (h : ℕ → K) (y : K) (hh : ∀ n, h n ∈ H)
      (hlim : Tendsto (fun n ↦ (h n : K ⧸ N)) atTop (𝓝 (y : K ⧸ N))) : y ∈ H := by
    obtain ⟨d, hdN, hd⟩ := exists_lift_tendsto N hN h y hlim
    exact hseq _ y (fun n ↦ mul_mem (hh n) (hNH (hdN n))) hd
  obtain ⟨a, M, ha, hM⟩ := exists_metrizable_approx (A := A) ⟨x, hx⟩
  have hlift (n : ℕ) : ∃ y ∈ H, (y : K ⧸ N) = (a n).val := by
    obtain ⟨han, hMc, hMm⟩ := hM n
    obtain ⟨y, hy⟩ := QuotientGroup.mk_surjective (a n).val
    refine ⟨y, ?_, hy⟩
    let M' : Subgroup (K ⧸ N) := (M n).map A.subtype
    have hM'n : M'.Normal := ⟨fun m hm g ↦ by
      obtain ⟨b, hb, rfl⟩ := hm
      have : g * b.val * g⁻¹ = b.val := by
        rw [Subgroup.mem_center_iff.1 b.property g, mul_inv_cancel_right]
      exact this ▸ ⟨b, hb, rfl⟩⟩
    have hM'c : IsClosed (M' : Set (K ⧸ N)) :=
      (hAc.isClosedEmbedding_subtypeVal).isClosedMap _ hMc
    let D : Subgroup K := M'.comap (QuotientGroup.mk' N)
    have hDn : D.Normal := hM'n.comap _
    have hDc : IsClosed (D : Set K) := hM'c.preimage continuous_quot_mk
    have hyD : y ∈ D := by
      change (y : K ⧸ N) ∈ M'
      rw [hy]
      exact ⟨a n, han, rfl⟩
    let j : M n → K ⧸ N := fun b ↦ b.val.val
    have hj : IsInducing j := IsInducing.subtypeVal.comp IsInducing.subtypeVal
    let S : Set (M n) := j ⁻¹' (QuotientGroup.mk '' ((H : Set K) ∩ D))
    have hcl : (⟨a n, han⟩ : M n) ∈ closure S := by
      rw [hj.closure_eq_preimage_closure_image]
      have himage : j '' S = QuotientGroup.mk '' ((H : Set K) ∩ D) := by
        refine image_preimage_eq_of_subset ?_
        rintro _ ⟨h, ⟨-, hD⟩, rfl⟩
        obtain ⟨b, hb, hbh⟩ := hD
        exact ⟨⟨b, hb⟩, hbh⟩
      change (a n).val ∈ closure (j '' S)
      rw [himage, ← hy]
      exact image_closure_subset_closure_image continuous_quot_mk
        ⟨y, hdense D hDn hDc hyD, rfl⟩
    obtain ⟨s, hsS, hs⟩ := mem_closure_iff_seq_limit.1 hcl
    choose h hh hhs using hsS
    refine lift_mem h y (fun m ↦ (hh m).1) ?_
    have := (hj.continuous.tendsto _).comp hs
    rw [hy]
    exact this.congr fun m ↦ (hhs m).symm
  choose y hyH hy using hlift
  refine lift_mem y x hyH ?_
  have := (continuous_subtypeVal.tendsto _).comp ha
  exact this.congr fun n ↦ (hy n).symm

end Lifting

/-! ## Precompact groups -/

section Completion

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A precompact Hausdorff group is a dense subgroup of a compact group. -/
private theorem exists_compact [T2Space G] (hG : IsPrecompactGroup G) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (c : G →* K), IsEmbedding c ∧ DenseRange c := by
  have : IsTopologicalGroup G := hG.1
  have hinv : ∀ U ∈ 𝓝 (1 : G), ∃ W ∈ 𝓝 (1 : G), ∀ g, ∀ w ∈ W, g * w * g⁻¹ ∈ U := by
    intro U hU
    obtain ⟨V, hVo, h1V, hVV⟩ : ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧
        ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, a⁻¹ * b * c ∈ U := by
      have hc : Continuous fun q : G × G × G ↦ q.1⁻¹ * q.2.1 * q.2.2 := by fun_prop
      have : (fun q : G × G × G ↦ q.1⁻¹ * q.2.1 * q.2.2) ⁻¹' U ∈ 𝓝 ((1 : G), (1 : G), (1 : G)) :=
        hc.continuousAt.preimage_mem_nhds (by simpa using hU)
      obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 this
      obtain ⟨C, hC, D, hD, hCD⟩ := mem_nhds_prod_iff.1 hB
      obtain ⟨V, hV, hVo, h1V⟩ := mem_nhds_iff.1 (inter_mem hA (inter_mem hC hD))
      exact ⟨V, hVo, h1V, fun a ha b hb c hc ↦
        hAB (mk_mem_prod (hV ha).1 (hCD (mk_mem_prod (hV hb).2.1 (hV hc).2.2)))⟩
    obtain ⟨F, hF⟩ := hG.2 V hVo h1V
    refine ⟨⋂ f ∈ F, (fun w ↦ f⁻¹ * w * f) ⁻¹' V, ?_, fun g w hw ↦ ?_⟩
    · refine (biInter_finset_mem F).2 fun f _ ↦ ?_
      have : Continuous fun w : G ↦ f⁻¹ * w * f := by fun_prop
      exact this.continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds h1V)
    · have : g⁻¹ ∈ ⋃ f ∈ F, (fun x ↦ f * x) '' V := by rw [hF]; trivial
      obtain ⟨f, hf, v, hv, hfv⟩ := mem_iUnion₂.1 this
      have hg : g = v⁻¹ * f⁻¹ := by
        rw [← mul_inv_rev, show f * v = g⁻¹ from hfv, inv_inv]
      have h1 : f⁻¹ * w * f ∈ V := mem_iInter₂.1 hw f hf
      have := hVV v hv _ h1 v hv
      have e : g * w * g⁻¹ = v⁻¹ * (f⁻¹ * w * f) * v := by rw [hg]; group
      rwa [e]
  let := IsTopologicalGroup.leftUniformSpace G
  have h𝓤 : 𝓤 G = comap (fun p : G × G ↦ p.1⁻¹ * p.2) (𝓝 1) := rfl
  have : IsUniformGroup G := by
    refine ⟨?_⟩
    rw [UniformContinuous, h𝓤, tendsto_comap_iff, uniformity_prod, tendsto_def]
    intro U hU
    obtain ⟨W, hW, hWU⟩ := hinv U hU
    obtain ⟨V, hV, hVW⟩ := exists_nhds_split_inv hW
    have h1 : (fun p : (G × G) × (G × G) ↦ (p.1.1, p.2.1)) ⁻¹'
        ((fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' V) ∈
        comap (fun p : (G × G) × (G × G) ↦ (p.1.1, p.2.1)) (𝓤 G) :=
      preimage_mem_comap (h𝓤 ▸ preimage_mem_comap hV)
    have h2 : (fun p : (G × G) × (G × G) ↦ (p.1.2, p.2.2)) ⁻¹'
        ((fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' V) ∈
        comap (fun p : (G × G) × (G × G) ↦ (p.1.2, p.2.2)) (𝓤 G) :=
      preimage_mem_comap (h𝓤 ▸ preimage_mem_comap hV)
    refine mem_of_superset (inter_mem_inf h1 h2) ?_
    rintro ⟨⟨a, b⟩, ⟨a', b'⟩⟩ ⟨ha, hb⟩
    change (a / b)⁻¹ * (a' / b') ∈ U
    have := hWU b _ (hVW _ ha _ hb)
    have e : (a / b)⁻¹ * (a' / b') = b * (a⁻¹ * a' / (b⁻¹ * b')) * b⁻¹ := by
      simp only [div_eq_mul_inv]
      group
    rwa [e]
  have htb : TotallyBounded (univ : Set G) := by
    intro d hd
    rw [h𝓤] at hd
    obtain ⟨U, hU, hUd⟩ := mem_comap.1 hd
    obtain ⟨V, hV, -, hVs, hVV⟩ := exists_closed_nhds_one_inv_eq_mul_subset hU
    have h1V : (1 : G) ∈ V := mem_of_mem_nhds hV
    obtain ⟨F, hF⟩ := hG.2 (interior V) isOpen_interior (mem_interior_iff_mem_nhds.2 hV)
    refine ⟨F, F.finite_toSet, fun x _ ↦ ?_⟩
    have : x ∈ ⋃ f ∈ F, (fun x ↦ f * x) '' interior V := by rw [hF]; trivial
    obtain ⟨f, hf, v, hv, rfl⟩ := mem_iUnion₂.1 this
    refine mem_iUnion₂.2 ⟨f, hf, hUd ?_⟩
    have : v⁻¹ ∈ V := by
      rw [← hVs]
      exact Set.inv_mem_inv.2 (interior_subset hv)
    have h2 : v⁻¹ * 1 ∈ U := hVV (mul_mem_mul this h1V)
    change (f * v)⁻¹ * f ∈ U
    rwa [mul_inv_rev, inv_mul_cancel_right, ← mul_one v⁻¹]
  have htb' : TotallyBounded (univ : Set (Additive G)) := htb
  have : T2Space (Additive G) := inferInstanceAs (T2Space G)
  have : IsUniformAddGroup (Additive G) := ⟨uniformContinuous_div (α := G)⟩
  let Ka := UniformSpace.Completion (Additive G)
  have : CompactSpace Ka := by
    refine ⟨isCompact_iff_totallyBounded_isComplete.2 ⟨?_, isComplete_univ⟩⟩
    have := (htb'.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe (α := Additive G)).closure_range]
      at this
  let K := Multiplicative Ka
  have : CompactSpace K := inferInstanceAs (CompactSpace Ka)
  have : T2Space K := inferInstanceAs (T2Space Ka)
  let c : G →* K := AddMonoidHom.toMultiplicativeRight
    (UniformSpace.Completion.toCompl (α := Additive G))
  exact ⟨K, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, c,
    (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding,
    UniformSpace.Completion.denseRange_coe (α := Additive G)⟩

/-- A subgroup of a compact group is precompact. -/
private theorem precompact_of_embedding [IsTopologicalGroup G] {K : Type} [Group K]
    [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K] (c : G →* K)
    (hc : IsEmbedding c) : IsPrecompactGroup G := by
  refine ⟨inferInstance, fun U hU h1 ↦ ?_⟩
  obtain ⟨O, hO, rfl⟩ := hc.isInducing.isOpen_iff.1 hU
  have h1O : (1 : K) ∈ O := by simpa using h1
  obtain ⟨V, hV, h1V, hVs, hVO⟩ : ∃ V : Set K, IsOpen V ∧ (1 : K) ∈ V ∧
      (∀ a ∈ V, a⁻¹ ∈ V) ∧ V ⊆ O := by
    obtain ⟨W, hWO, hW, h1W⟩ := mem_nhds_iff.1 (hO.mem_nhds h1O)
    refine ⟨W⁻¹ ∩ W, hW.inv.inter hW, ⟨by simpa using h1W, h1W⟩,
      fun a ha ↦ ⟨by simpa using ha.2, ha.1⟩, fun a ha ↦ hWO ha.2⟩
  obtain ⟨t, ht⟩ := (isClosed_closure (s := range c)).isCompact.elim_finite_subcover
    (fun g : G ↦ (fun k ↦ (c g)⁻¹ * k) ⁻¹' V)
    (fun g ↦ hV.preimage (continuous_const_mul _)) (fun k hk ↦ by
      have hnh : (fun y ↦ k⁻¹ * y) ⁻¹' V ∈ 𝓝 k :=
        (hV.preimage (continuous_const_mul _)).mem_nhds (by simpa using h1V)
      obtain ⟨_, hy, g, rfl⟩ := mem_closure_iff_nhds.1 hk _ hnh
      refine mem_iUnion.2 ⟨g, ?_⟩
      simpa using hVs _ hy)
  refine ⟨t, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨g, hg, hx⟩ := mem_iUnion₂.1 (ht (subset_closure (mem_range_self (f := c) x)))
  refine mem_iUnion₂.2 ⟨g, hg, g⁻¹ * x, ?_, mul_inv_cancel_left _ _⟩
  change c (g⁻¹ * x) ∈ O
  rw [map_mul, map_inv]
  exact hVO hx

end Completion

/-! ## Minimal and totally minimal groups -/

section Minimal

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Totally minimal groups are minimal. -/
private theorem minimal_of_total (hG : IsTotallyMinimalGroup G) : IsMinimalGroup G := by
  obtain ⟨htg, ht2, hopen⟩ := hG
  refine ⟨htg, ht2, fun t' hle htg' ht2' ↦ le_antisymm (fun U hU ↦ ?_) hle⟩
  have := @hopen G _ t' (MonoidHom.id G) htg' ht2' (continuous_id_of_le hle) surjective_id U hU
  rwa [MonoidHom.coe_id, image_id] at this

/-- A central homomorphism into a minimal group whose inverse on the closed image is continuous
is continuous. -/
private theorem continuous_of_central (hG : IsMinimalGroup G) {C : Type} [Group C]
    [TopologicalSpace C] [IsTopologicalGroup C] [T2Space C] (f : C →* G)
    (hf : ∀ (a : C) (g : G), Commute (f a) g) (hclosed : IsClosed (range f))
    (r : range f → C) (hr : Continuous r) (hrf : ∀ a, r ⟨f a, a, rfl⟩ = a) : Continuous f := by
  obtain ⟨htg, ht2, hmin⟩ := hG
  let m : G × C →* G := MonoidHom.noncommCoprod (MonoidHom.id G) f fun g a ↦ (hf a g).symm
  have hm : Surjective m := fun g ↦ ⟨(g, 1), by simp [m]⟩
  have hker : IsClosed (m.ker : Set (G × C)) := by
    let S : Set (G × C) := Prod.fst ⁻¹' range f
    have hS : IsClosed S := hclosed.preimage continuous_fst
    let φ : S → C := fun p ↦ r ⟨p.val.1, p.property⟩ * p.val.2
    have hφ : Continuous φ :=
      (hr.comp ((continuous_fst.comp continuous_subtypeVal).subtype_mk _)).mul
        (continuous_snd.comp continuous_subtypeVal)
    have himage : (m.ker : Set (G × C)) = Subtype.val '' (φ ⁻¹' {1}) := by
      ext ⟨g, a⟩
      constructor
      · intro h
        have h' : g * f a = 1 := h
        have hg : f a⁻¹ = g := by rw [map_inv]; exact (eq_inv_of_mul_eq_one_left h').symm
        refine ⟨⟨(g, a), a⁻¹, hg⟩, ?_, rfl⟩
        change r ⟨g, _⟩ * a = 1
        have : (⟨g, a⁻¹, hg⟩ : range f) = ⟨f a⁻¹, a⁻¹, rfl⟩ := Subtype.ext hg.symm
        rw [this, hrf, inv_mul_cancel]
      · rintro ⟨⟨⟨g', a'⟩, b, hb⟩, h, he⟩
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
        have hb' : f b = g' := hb
        subst hb'
        have h' : b * a' = 1 := by
          have : r ⟨f b, b, rfl⟩ * a' = 1 := h
          rwa [hrf] at this
        change f b * f a' = 1
        rw [← map_mul, h', map_one]
    rw [himage]
    exact hS.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_singleton.preimage hφ)
  have := hker
  obtain ⟨e, he⟩ : ∃ e : (G × C) ⧸ m.ker ≃* G, ∀ p, e.symm (m p) = (p : (G × C) ⧸ m.ker) :=
    ⟨QuotientGroup.quotientKerEquivOfSurjective m hm, fun _ ↦ (MulEquiv.symm_apply_eq _).2 rfl⟩
  have hi : Continuous e.symm := by
    have : (e.symm : G → (G × C) ⧸ m.ker) =
        fun g ↦ ((g, (1 : C)) : (G × C) ⧸ m.ker) := by
      funext g
      rw [← he]
      simp [m]
    rw [this]
    exact continuous_quot_mk.comp (continuous_id.prodMk continuous_const)
  have hσg : @IsTopologicalGroup G (TopologicalSpace.induced e.symm inferInstance) _ :=
    isTopologicalGroup_induced e.symm.toMonoidHom
  have hσ2 : @T2Space G (TopologicalSpace.induced e.symm inferInstance) :=
    @T2Space.of_injective_continuous G _ (TopologicalSpace.induced e.symm inferInstance) _ _ e.symm
      e.symm.injective continuous_induced_dom
  have heq := hmin (TopologicalSpace.induced e.symm inferInstance) hi.le_induced hσg hσ2
  have hind : IsInducing e.symm := ⟨heq.symm⟩
  have h1 : Continuous fun a : C ↦ (((1 : G), a) : (G × C) ⧸ m.ker) :=
    QuotientGroup.continuous_mk.comp (continuous_const.prodMk continuous_id)
  have h2 : (fun a : C ↦ (((1 : G), a) : (G × C) ⧸ m.ker)) = e.symm ∘ f := by
    funext a
    have : m ((1 : G), a) = f a := by simp [m]
    exact (he _).symm.trans (congrArg e.symm this)
  exact hind.continuous_iff.2 (h2 ▸ h1)

/-- The center of a minimal group is minimal. -/
private theorem minimal_center (hG : IsMinimalGroup G) : IsMinimalGroup (Subgroup.center G) := by
  have := hG.1
  have := hG.2.1
  refine ⟨inferInstance, inferInstance, fun t' hle htg' ht2' ↦ le_antisymm ?_ hle⟩
  have hclosed : IsClosed (range (Subgroup.center G).subtype) := by
    rw [Subgroup.coe_subtype, Subtype.range_coe]
    have : (Subgroup.center G : Set G) = ⋂ g : G, {a | g * a = a * g} := by
      ext a
      simp [Subgroup.mem_center_iff]
    rw [this]
    exact isClosed_iInter fun g ↦ isClosed_eq (continuous_const_mul g) (continuous_mul_const g)
  have hmem (z : range (Subgroup.center G).subtype) : z.val ∈ Subgroup.center G := by
    obtain ⟨a, ha⟩ := z.property
    exact ha ▸ a.property
  let r : range (Subgroup.center G).subtype → Subgroup.center G := fun z ↦ ⟨z.val, hmem z⟩
  have hr0 : @Continuous _ _ _ instTopologicalSpaceSubtype r :=
    continuous_subtypeVal.subtype_mk _
  have hr : @Continuous _ _ _ t' r := continuous_le_rng hle hr0
  have hcont : @Continuous _ _ t' _ (Subgroup.center G).subtype := by
    let _ := t'
    exact continuous_of_central hG (Subgroup.center G).subtype
      (fun a g ↦ (Subgroup.mem_center_iff.1 a.property g).symm) hclosed r hr fun _ ↦ rfl
  exact continuous_iff_le_induced.1 hcont

/-- Precompactness is inherited from the center and the quotient by the center. -/
private theorem precompact_of_center [IsTopologicalGroup G]
    (hZ : IsPrecompactGroup (Subgroup.center G))
    (hQ : IsPrecompactGroup (G ⧸ Subgroup.center G)) : IsPrecompactGroup G := by
  classical
  refine ⟨inferInstance, fun U hU h1 ↦ ?_⟩
  obtain ⟨V, hV, h1V, hVU⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
  obtain ⟨F, hF⟩ := hQ.2 (QuotientGroup.mk '' V) (QuotientGroup.isOpenMap_coe V hV)
    ⟨1, h1V, rfl⟩
  obtain ⟨E, hE⟩ := hZ.2 (Subtype.val ⁻¹' V) (hV.preimage continuous_subtypeVal) h1V
  choose lift hlift using QuotientGroup.mk_surjective (s := Subgroup.center G)
  refine ⟨F.biUnion fun f ↦ E.image fun e ↦ lift f * e.val, eq_univ_of_forall fun g ↦ ?_⟩
  obtain ⟨f, hf, _, ⟨v, hv, rfl⟩, hfv⟩ := mem_iUnion₂.1
    (hF.symm ▸ mem_univ (g : G ⧸ Subgroup.center G))
  have hz : (lift f * v)⁻¹ * g ∈ Subgroup.center G := by
    refine QuotientGroup.eq.1 ?_
    rw [QuotientGroup.mk_mul, hlift]
    exact hfv
  obtain ⟨e, he, w, hw, hew⟩ := mem_iUnion₂.1 (hE.symm ▸ mem_univ (⟨_, hz⟩ : Subgroup.center G))
  have hew' : e.val * w.val = (lift f * v)⁻¹ * g := congrArg Subtype.val hew
  refine mem_iUnion₂.2 ⟨lift f * e.val, Finset.mem_biUnion.2
    ⟨f, hf, Finset.mem_image.2 ⟨e, he, rfl⟩⟩, v * w.val, hVU (mul_mem_mul hv hw), ?_⟩
  change lift f * e.val * (v * w.val) = g
  have hc : v * e.val = e.val * v := Subgroup.mem_center_iff.1 e.property v
  calc lift f * e.val * (v * w.val) = lift f * (e.val * v) * w.val := by simp only [mul_assoc]
    _ = lift f * v * (e.val * w.val) := by rw [← hc]; simp only [mul_assoc]
    _ = g := by rw [hew', mul_inv_cancel_left]

/-- Total minimality passes to quotients by closed normal subgroups. -/
private theorem total_quotient (hG : IsTotallyMinimalGroup G) (N : Subgroup G) [N.Normal]
    (hN : IsClosed (N : Set G)) : IsTotallyMinimalGroup (G ⧸ N) := by
  obtain ⟨htg, ht2, hopen⟩ := hG
  have := hN
  refine ⟨inferInstance, inferInstance, fun H _ _ φ hH hH2 hφ hs U hU ↦ ?_⟩
  have h := hopen H (φ.comp (QuotientGroup.mk' N)) hH hH2 (hφ.comp continuous_quot_mk)
    (hs.comp QuotientGroup.mk_surjective) (QuotientGroup.mk ⁻¹' U)
    (hU.preimage continuous_quot_mk)
  have e : φ.comp (QuotientGroup.mk' N) '' (QuotientGroup.mk ⁻¹' U) = φ '' U := by
    rw [MonoidHom.coe_comp, image_comp, QuotientGroup.coe_mk',
      image_preimage_eq _ QuotientGroup.mk_surjective]
  rwa [e] at h

/-- A totally minimal nilpotent group is precompact. -/
private theorem precompact_of_nilpotent (G : Type) [Group G] [Group.IsNilpotent G] :
    ∀ [TopologicalSpace G], IsTotallyMinimalGroup G → IsPrecompactGroup G := by
  refine Group.nilpotent_center_quotient_ind
    (P := fun G _ _ ↦ ∀ [TopologicalSpace G], IsTotallyMinimalGroup G → IsPrecompactGroup G)
    G (fun G _ _ _ hG ↦ ?_) fun G _ _ ih _ hG ↦ ?_
  · have := hG.1
    exact ⟨hG.1, fun U _ h1 ↦ ⟨{1}, eq_univ_of_forall fun x ↦
      mem_iUnion₂.2 ⟨1, Finset.mem_singleton_self _, 1, h1, Subsingleton.elim _ _⟩⟩⟩
  · have := hG.1
    have := hG.2.1
    have hmin := minimal_center (minimal_of_total hG)
    obtain ⟨K, _, _, _, _, _, ι, hι, -⟩ :=
      Solutions.Prodanov.exists_compact_completion (Subgroup.center G) hmin
    have hZc : IsClosed (Subgroup.center G : Set G) := by
      have : (Subgroup.center G : Set G) = ⋂ g : G, {a | g * a = a * g} := by
        ext a
        simp [Subgroup.mem_center_iff]
      rw [this]
      exact isClosed_iInter fun g ↦ isClosed_eq (continuous_const_mul g) (continuous_mul_const g)
    exact precompact_of_center (precompact_of_embedding ι hι)
      (ih (total_quotient hG _ hZc))

/-- A totally minimal group meets every closed normal subgroup of a compact group, in which it is
dense, in a dense set. -/
private theorem totally_dense (hG : IsTotallyMinimalGroup G) {K : Type} [Group K]
    [TopologicalSpace K] [IsTopologicalGroup K] (c : G →* K) (hc : Continuous c)
    (hd : DenseRange c) (D : Subgroup K) [D.Normal] (hD : IsClosed (D : Set K)) :
    (D : Set K) ⊆ closure ((c.range : Set K) ∩ D) := by
  obtain ⟨htg, ht2, hopen⟩ := hG
  have := hD
  intro d hdD
  refine mem_closure_iff.2 fun O hO hdO ↦ ?_
  have hcont : Continuous fun p : K × K ↦ d * p.1 * p.2⁻¹ := by fun_prop
  have : (fun p : K × K ↦ d * p.1 * p.2⁻¹) ⁻¹' O ∈ 𝓝 ((1 : K), (1 : K)) :=
    (hO.preimage hcont).mem_nhds (by simpa using hdO)
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 this
  obtain ⟨V, hVAB, hV, h1V⟩ := mem_nhds_iff.1 (inter_mem hA hB)
  let q := QuotientGroup.mk' D
  let ψ : G →* (q.comp c).range := (q.comp c).rangeRestrict
  have hψ : Continuous ψ := (continuous_quot_mk.comp hc).subtype_mk _
  have hψo := hopen (q.comp c).range ψ inferInstance inferInstance hψ
    (q.comp c).rangeRestrict_surjective (c ⁻¹' V) (hV.preimage hc)
  obtain ⟨P, hP, hPe⟩ := isOpen_induced_iff.1 hψo
  have h1P : (1 : K ⧸ D) ∈ P := by
    have : (1 : (q.comp c).range) ∈ Subtype.val ⁻¹' P := by
      rw [hPe]
      exact ⟨1, by simpa using h1V, map_one ψ⟩
    exact this
  have hqd : q d = 1 := (QuotientGroup.eq_one_iff d).2 hdD
  let W : Set K := (fun k ↦ d⁻¹ * k) ⁻¹' V ∩ q ⁻¹' P
  have hW : IsOpen W :=
    (hV.preimage (continuous_const_mul _)).inter (hP.preimage continuous_quot_mk)
  have hdW : d ∈ W := ⟨by simpa using h1V, by rw [mem_preimage, hqd]; exact h1P⟩
  obtain ⟨g, hgV, hgP⟩ := hd.exists_mem_open hW ⟨d, hdW⟩
  have hgψ : ψ g ∈ ψ '' (c ⁻¹' V) := by
    rw [← hPe]
    exact hgP
  obtain ⟨h, hhV, hh⟩ := hgψ
  have hq : q (c h) = q (c g) := congrArg Subtype.val hh
  have hmem : c g * (c h)⁻¹ ∈ D := by
    refine (QuotientGroup.eq_one_iff _).1 ?_
    change q (c g * (c h)⁻¹) = 1
    rw [map_mul, map_inv, hq, mul_inv_cancel]
  refine ⟨c g * (c h)⁻¹, ?_, ⟨g * h⁻¹, by rw [map_mul, map_inv]⟩, hmem⟩
  have := hAB (mk_mem_prod (hVAB hgV).1 (hVAB hhV).2)
  simpa using this

end Minimal

/-! ## The two theorems -/

/-- Nilpotence in the sense of the catalogue implies nilpotence. -/
private theorem nilpotent_of_catalogue {G : Type} [Group G] (h : IsNilpotentGroup G) :
    Group.IsNilpotent G := by
  obtain ⟨n, hn⟩ := h
  have key : ∀ i j : ℕ, i + j = n →
      RecentProgress3Part1.lowerCentralSeries j G ⊆ Subgroup.upperCentralSeries G i := by
    intro i
    induction i with
    | zero =>
      intro j hj x hx
      obtain rfl : j = n := by omega
      rw [hn] at hx
      rw [Subgroup.upperCentralSeries_zero]
      exact Subgroup.mem_bot.2 hx
    | succ i ih =>
      intro j hj x hx
      refine Subgroup.mem_upperCentralSeries_succ_iff.2 fun y ↦ ?_
      have hmem : y * x * y⁻¹ * x⁻¹ ∈ RecentProgress3Part1.lowerCentralSeries (j + 1) G :=
        Subgroup.subset_closure ⟨y, mem_univ _, x, hx, rfl⟩
      have := inv_mem (ih (j + 1) (by omega) hmem)
      simpa only [commutatorElement_def, mul_inv_rev, inv_inv, mul_assoc] using this
  exact ⟨n, eq_top_iff.2 fun x _ ↦ key n 0 (by omega) (mem_univ x)⟩

/-- Every sequentially complete totally minimal nilpotent group is compact. -/
theorem proved2004 : SequentiallyCompleteTotallyMinimalNilpotentIsCompact := by
  intro G _ _ hseq hG hnil
  have : Group.IsNilpotent G := nilpotent_of_catalogue hnil
  have := hseq.1
  have := hseq.2.1
  obtain ⟨K, _, _, _, _, _, c, hc, hd⟩ := exists_compact (precompact_of_nilpotent G hG)
  have hHseq (h : ℕ → K) (y : K) (hh : ∀ n, h n ∈ c.range)
      (hlim : Tendsto h atTop (𝓝 y)) : y ∈ c.range := by
    choose s hs using hh
    have hcs : Tendsto (fun n ↦ c (s n)) atTop (𝓝 y) := hlim.congr fun n ↦ (hs n).symm
    obtain ⟨x, hx⟩ := hseq.2.2 s fun U hU h1 ↦ by
      obtain ⟨O, hO, rfl⟩ := hc.isInducing.isOpen_iff.1 hU
      have h1O : (1 : K) ∈ O := by simpa using h1
      have h1' : Tendsto (fun p : ℕ × ℕ ↦ c (s p.1)) atTop (𝓝 y) := by
        rw [← prod_atTop_atTop_eq]
        exact hcs.comp tendsto_fst
      have h2' : Tendsto (fun p : ℕ × ℕ ↦ c (s p.2)) atTop (𝓝 y) := by
        rw [← prod_atTop_atTop_eq]
        exact hcs.comp tendsto_snd
      have hl : Tendsto (fun p : ℕ × ℕ ↦ (c (s p.1))⁻¹ * c (s p.2)) atTop (𝓝 1) := by
        simpa only [inv_mul_cancel] using h1'.inv.mul h2'
      have hr : Tendsto (fun p : ℕ × ℕ ↦ c (s p.1) * (c (s p.2))⁻¹) atTop (𝓝 1) := by
        simpa only [mul_inv_cancel] using h1'.mul h2'.inv
      obtain ⟨⟨a, b⟩, hab⟩ := eventually_atTop.1
        ((hl.eventually_mem (hO.mem_nhds h1O)).and (hr.eventually_mem (hO.mem_nhds h1O)))
      refine ⟨max a b, fun m hm n hn ↦ ?_⟩
      have := hab (m, n) ⟨(le_max_left a b).trans hm, (le_max_right a b).trans hn⟩
      simpa only [mem_preimage, map_mul, map_inv] using this
    exact ⟨x, tendsto_nhds_unique ((hc.continuous.tendsto x).comp hx) hcs⟩
  have hclosed (i : ℕ) : IsClosed (Subgroup.upperCentralSeries K i : Set K) := by
    induction i with
    | zero =>
      rw [Subgroup.upperCentralSeries_zero, Subgroup.coe_bot]
      exact isClosed_singleton
    | succ i ih =>
      have : (Subgroup.upperCentralSeries K (i + 1) : Set K) =
          ⋂ y : K, {x | x * y * x⁻¹ * y⁻¹ ∈ Subgroup.upperCentralSeries K i} := by
        ext x
        simp only [SetLike.mem_coe, Subgroup.mem_upperCentralSeries_succ_iff, commutatorElement_def,
          mem_iInter, mem_ofPred_eq]
      rw [this]
      exact isClosed_iInter fun y ↦ ih.preimage (by fun_prop)
  have hsub (i : ℕ) : Subgroup.upperCentralSeries K i ≤ c.range := by
    induction i with
    | zero =>
      rw [Subgroup.upperCentralSeries_zero]
      exact bot_le
    | succ i ih =>
      intro x hx
      refine center_step c.range (fun D hDn hDc ↦ totally_dense hG c hc.continuous hd D hDc) hHseq
        (Subgroup.upperCentralSeries K i) (hclosed i) ih x ?_
      refine Subgroup.mem_center_iff.2 fun q ↦ ?_
      obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective q
      have h : ((x * y * x⁻¹ * y⁻¹ : K) : K ⧸ Subgroup.upperCentralSeries K i) = 1 :=
        (QuotientGroup.eq_one_iff _).2 (Subgroup.mem_upperCentralSeries_succ_iff.1 hx y)
      simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at h
      exact (commutatorElement_eq_one_iff_mul_comm.1 h).symm
  have hmap (i : ℕ) :
      ∀ g ∈ Subgroup.upperCentralSeries G i, c g ∈ Subgroup.upperCentralSeries K i := by
    induction i with
    | zero =>
      intro g hg
      rw [Subgroup.upperCentralSeries_zero, Subgroup.mem_bot] at hg ⊢
      rw [hg, map_one]
    | succ i ih =>
      intro g hg
      refine Subgroup.mem_upperCentralSeries_succ_iff.2 fun y ↦ ?_
      have hcl : IsClosed {y : K | c g * y * (c g)⁻¹ * y⁻¹ ∈ Subgroup.upperCentralSeries K i} :=
        (hclosed i).preimage (by fun_prop)
      refine hcl.closure_subset_iff.2 ?_ (hd y)
      rintro _ ⟨h, rfl⟩
      have := ih _ (Subgroup.mem_upperCentralSeries_succ_iff.1 hg h)
      simpa only [mem_ofPred_eq, commutatorElement_def, map_mul, map_inv] using this
  have hsurj : Surjective c := by
    obtain ⟨n, hn⟩ := Group.IsNilpotent.nilpotent G
    intro x
    have hx : x ∈ Subgroup.upperCentralSeries K n := by
      refine (hclosed n).closure_subset_iff.2 ?_ (hd x)
      rintro _ ⟨g, rfl⟩
      exact hmap n g (hn ▸ Subgroup.mem_top g)
    exact hsub n hx
  exact (hc.toHomeomorphOfSurjective hsurj).symm.compactSpace

/-- A countably compact group is precompact. -/
private theorem precompact_of_countablyCompact {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CountablyCompactSpace G] : IsPrecompactGroup G := by
  classical
  refine ⟨inferInstance, fun U hU h1 ↦ ?_⟩
  by_contra hn
  push Not at hn
  have hchoose (F : Finset G) : ∃ x : G, ∀ f ∈ F, f⁻¹ * x ∉ U := by
    obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).1 (hn F)
    exact ⟨x, fun f hf h ↦ hx (mem_iUnion₂.2 ⟨f, hf, _, h, mul_inv_cancel_left _ _⟩)⟩
  choose pick hpick using hchoose
  let F : ℕ → Finset G := fun n ↦ Nat.rec ∅ (fun _ F ↦ insert (pick F) F) n
  let x : ℕ → G := fun n ↦ pick (F n)
  have hF : Monotone F := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  have hx (m n : ℕ) (hmn : m < n) : (x m)⁻¹ * x n ∉ U :=
    hpick (F n) (x m) (hF hmn (Finset.mem_insert_self _ _))
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x
    (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨V, hV, hVV⟩ := exists_nhds_split_inv (hU.mem_nhds h1)
  have hnh : (fun y ↦ a⁻¹ * y) ⁻¹' V⁻¹ ∈ 𝓝 a :=
    (continuous_const_mul a⁻¹).continuousAt.preimage_mem_nhds
      (by simpa using inv_mem_nhds_one G hV)
  have hf := (mapClusterPt_iff_frequently.1 ha) _ hnh
  obtain ⟨m, -, hm⟩ := frequently_atTop.1 hf 0
  obtain ⟨n, hmn, hn'⟩ := frequently_atTop.1 hf (m + 1)
  refine hx m n hmn ?_
  have := hVV _ (show (a⁻¹ * x m)⁻¹ ∈ V from hm) _ (show (a⁻¹ * x n)⁻¹ ∈ V from hn')
  have e : (a⁻¹ * x m)⁻¹ / (a⁻¹ * x n)⁻¹ = (x m)⁻¹ * x n := by
    rw [div_inv_eq_mul]
    group
  rwa [e] at this

/-- A countably compact totally minimal group has compact center. -/
private theorem compact_center {G : Type} [Group G] [TopologicalSpace G]
    [CountablyCompactSpace G] (hG : IsTotallyMinimalGroup G) :
    IsCompact (Subgroup.center G : Set G) := by
  have := hG.1
  have := hG.2.1
  obtain ⟨K, _, _, _, _, _, c, hc, hd⟩ :=
    exists_compact (precompact_of_countablyCompact (G := G))
  have hHseq (h : ℕ → K) (y : K) (hh : ∀ n, h n ∈ c.range)
      (hlim : Tendsto h atTop (𝓝 y)) : y ∈ c.range := by
    choose s hs using hh
    have hcs : Tendsto (fun n ↦ c (s n)) atTop (𝓝 y) := hlim.congr fun n ↦ (hs n).symm
    obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s
      (Eventually.of_forall fun _ ↦ mem_univ _)
    have : ClusterPt (c a) (𝓝 y) :=
      ClusterPt.mono (MapClusterPt.continuousAt_comp hc.continuous.continuousAt ha) hcs
    exact ⟨a, eq_of_nhds_neBot this⟩
  have hbot : IsClosed ((⊥ : Subgroup K) : Set K) := by
    rw [Subgroup.coe_bot]
    exact isClosed_singleton
  have hsub : (Subgroup.center K : Set K) ⊆ c.range := by
    intro x hx
    refine center_step c.range (fun D hDn hDc ↦ totally_dense hG c hc.continuous hd D hDc) hHseq
      ⊥ hbot bot_le x (Subgroup.mem_center_iff.2 fun q ↦ ?_)
    obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective q
    exact congrArg QuotientGroup.mk (Subgroup.mem_center_iff.1 hx y)
  have himage : c '' (Subgroup.center G : Set G) = Subgroup.center K := by
    refine Subset.antisymm ?_ fun x hx ↦ ?_
    · rintro _ ⟨g, hg, rfl⟩
      refine Subgroup.mem_center_iff.2 fun y ↦ ?_
      have hcl : IsClosed {y : K | y * c g = c g * y} :=
        isClosed_eq (continuous_mul_const _) (continuous_const_mul _)
      refine hcl.closure_subset_iff.2 ?_ (hd y)
      rintro _ ⟨h, rfl⟩
      change c h * c g = c g * c h
      rw [← map_mul, ← map_mul, Subgroup.mem_center_iff.1 hg h]
    · obtain ⟨g, rfl⟩ := hsub hx
      refine ⟨g, Subgroup.mem_center_iff.2 fun h ↦ hc.injective ?_, rfl⟩
      rw [map_mul, map_mul, Subgroup.mem_center_iff.1 hx (c h)]
  have hKc : IsClosed (Subgroup.center K : Set K) := by
    have : (Subgroup.center K : Set K) = ⋂ g : K, {a | g * a = a * g} := by
      ext a
      simp [Subgroup.mem_center_iff]
    rw [this]
    exact isClosed_iInter fun g ↦ isClosed_eq (continuous_const_mul g) (continuous_mul_const g)
  rw [hc.isInducing.isCompact_iff, himage]
  exact hKc.isCompact

/-- If a countably compact totally minimal group has a quotient by its center with a suitable
set, then it has a suitable set. -/
theorem proved4193 : CountablyCompactTotallyMinimalQuotientByCenterSuitableSetLifts := by
  intro G _ _ Q _ _ q _ hG hQ hQ2 hq hker hS
  refine Resolved.TbeOp3972.proved G Q q hG.1 hG.2.1 inferInstance hQ hQ2 hq ?_ hS
  have : {g : G | q g = 1} = (Subgroup.center G : Set G) := by
    ext g
    rw [mem_ofPred_eq, hker, SetLike.mem_coe, Subgroup.mem_center_iff]
    exact forall_congr' fun _ ↦ eq_comm
  rw [this]
  exact compact_center hG

end TopologyByExample.OpenProblems.Resolved.TbeOp2004
