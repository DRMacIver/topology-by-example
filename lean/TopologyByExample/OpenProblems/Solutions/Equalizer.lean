/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeTopGroup
import Mathlib.Analysis.Normed.Operator.BanachSteinhaus
import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.Algebra.SeparationQuotient.Basic

/-!
# TBE-OP-0662. Countable compactness is invariant under M-equivalence

This proves the M-equivalence conclusion of ZhouXiang Huang,
*Countable compactness is A-invariant*, arXiv:2610.12131v1, Theorem 1.2.
We use Huang's finite equalizer argument (Theorem 3.8) in scalar form.
Banach–Steinhaus provides uniform bounds on the lengths of the two
families of linear combinations. We only compactify the target space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Function Topology Multiplicative
open scoped BoundedContinuousFunction
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.Equalizer

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Obtaining the Markov universal property

Pass from the existing free topological group to its Hausdorff separation quotient.
The continuous real functions on the generators still extend, so the generator map
is an embedding for a Tychonoff space. -/

private abbrev G (X : Type) [TopologicalSpace X] := SeparationQuotient (FreeTopGroup X)

private def gen (x : X) : G X := SeparationQuotient.mk (FreeTopGroup.ι x)

private theorem gen_cont : Continuous (gen : X → G X) :=
  SeparationQuotient.continuous_mk.comp FreeTopGroup.continuous_ι

private theorem gen_ext {H : Type} [Group H] {φ ψ : G X →* H}
    (h : ∀ x, φ (gen x) = ψ (gen x)) : φ = ψ := by
  have he : φ.comp SeparationQuotient.mkMonoidHom = ψ.comp SeparationQuotient.mkMonoidHom :=
    FreeTopGroup.hom_ext h
  ext x
  obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk x
  exact DFunLike.congr_fun he a

private theorem extend {H : Type} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (f : X → H) (hf : Continuous f) :
    ∃ φ : G X →* H, Continuous φ ∧ ∀ x, φ (gen x) = f x := by
  let L := FreeTopGroup.lift f
  have hc : Continuous L := FreeTopGroup.continuous_lift hf
  have hi : ∀ a b, Inseparable a b → L a = L b := fun _ _ h ↦ (h.map hc).eq
  let φ : G X →* H :=
    { toFun := SeparationQuotient.lift L hi
      map_one' := map_one L
      map_mul' := Quotient.ind₂ <| map_mul L }
  exact ⟨φ, SeparationQuotient.continuous_lift hc, FreeTopGroup.lift_ι f⟩

private theorem scalar (f : X → ℝ) (hf : Continuous f) :
    ∃ φ : G X →* Multiplicative ℝ, Continuous φ ∧ ∀ x, (φ (gen x)).toAdd = f x := by
  obtain ⟨φ, hφ, h⟩ := extend (ofAdd ∘ f) (continuous_ofAdd.comp hf)
  exact ⟨φ, hφ, fun x ↦ congrArg toAdd (h x)⟩

private theorem markov [T35Space X] : IsMarkovFreeTopGroup X (G X) gen := by
  refine ⟨inferInstance, inferInstance, ?_, ?_⟩
  · refine ⟨isInducing_iff_nhds.2 fun x ↦ le_antisymm
      (tendsto_iff_comap.mp (gen_cont.tendsto x)) ?_, ?_⟩
    · intro s hs
      obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hs
      obtain ⟨f, hc, hz, hone⟩ :=
        CompletelyRegularSpace.completely_regular_isOpen x U ho hx
      obtain ⟨φ, hφ, he⟩ := scalar (fun y ↦ (f y : ℝ)) (continuous_subtypeVal.comp hc)
      refine mem_comap.mpr ⟨(toAdd ∘ φ) ⁻¹' ({1}ᶜ : Set ℝ), ?_, ?_⟩
      · apply (continuous_toAdd.comp hφ).continuousAt.preimage_mem_nhds
        exact isClosed_singleton.isOpen_compl.mem_nhds (by simp [he, hz])
      · intro y hy
        apply hU
        by_contra h
        exact hy (show (φ (gen y)).toAdd = 1 by rw [he, hone h]; rfl)
    · intro x y he
      by_contra h
      obtain ⟨f, hf, hne⟩ := separatesPoints_continuous_of_t35Space h
      obtain ⟨φ, _, hφ⟩ := scalar f hf
      exact hne (by rw [← hφ, ← hφ, he])
  · intro H _ _ _ _ f hf
    obtain ⟨φ, hφ, he⟩ := extend f hf
    exact ⟨φ, ⟨hφ, he⟩, fun ψ hψ ↦ gen_ext fun x ↦ (hψ.2 x).trans (he x).symm⟩

/-! ### Pullback of scalar homomorphisms

Each generator maps to a finite word. For real-valued homomorphisms, the word
acts by its integer exponent sums. The two pullbacks compose to the identity. -/

private def dot (a : X →₀ ℤ) (f : X → ℝ) : ℝ :=
  ∑ x ∈ a.support, (a x : ℝ) * f x

private def abel : FreeTopGroup X →* Multiplicative (X →₀ ℤ) :=
  FreeTopGroup.lift fun x ↦ ofAdd (Finsupp.single x 1)

private theorem eval (φ : G X →* Multiplicative ℝ) (g : FreeTopGroup X) :
    (φ (SeparationQuotient.mk g)).toAdd =
      dot (abel g).toAdd (fun x ↦ (φ (gen x)).toAdd) := by
  let f := fun x ↦ (φ (gen x)).toAdd
  let L : (X →₀ ℤ) →+ ℝ := Finsupp.liftAddHom fun x ↦ zmultiplesHom ℝ (f x)
  have he : φ.comp SeparationQuotient.mkMonoidHom = L.toMultiplicative.comp abel := by
    apply FreeTopGroup.hom_ext
    intro x
    change φ (gen x) = L.toMultiplicative (abel (FreeTopGroup.ι x))
    simp [abel, L, f]
  change ((φ.comp SeparationQuotient.mkMonoidHom) g).toAdd = _
  rw [he]
  change L (abel g).toAdd = _
  simp [L, Finsupp.liftAddHom_apply, Finsupp.sum, dot, f]

private def act (a : X → Y →₀ ℤ) (f : Y → ℝ) (x : X) := dot (a x) f

private def Good (a : X → Y →₀ ℤ) : Prop :=
  ∀ f : Y → ℝ, Continuous f → Continuous (act a f)

private def rep (φ : G X →* G Y) (x : X) : Y →₀ ℤ :=
  (abel (SeparationQuotient.surjective_mk (φ (gen x))).choose).toAdd

private theorem rep_apply (φ : G X →* G Y) (F : G Y →* Multiplicative ℝ) (x : X) :
    act (rep φ) (fun y ↦ (F (gen y)).toAdd) x = (F (φ (gen x))).toAdd := by
  unfold act rep
  rw [← eval, (SeparationQuotient.surjective_mk (φ (gen x))).choose_spec]

private theorem rep_good (φ : G X →* G Y) (hc : Continuous φ) : Good (rep φ) := by
  intro f hf
  obtain ⟨F, hF, he⟩ := scalar f hf
  have e : act (rep φ) f = toAdd ∘ F ∘ φ ∘ gen := by
    rw [← funext he]
    exact funext (rep_apply φ F)
  rw [e]
  exact continuous_toAdd.comp (hF.comp (hc.comp gen_cont))

private theorem rows [T35Space X] [T35Space Y] (h : AreMEquivalent X Y) :
    ∃ (a : X → Y →₀ ℤ) (b : Y → X →₀ ℤ), Good a ∧ Good b ∧
      ∀ f, Continuous f → ∀ y, act b (act a f) y = f y := by
  obtain ⟨e, he, hi⟩ := h (G X) (G Y) gen gen markov markov
  refine ⟨rep e.toMonoidHom, rep e.symm.toMonoidHom, rep_good _ he, rep_good _ hi, ?_⟩
  intro f hf y
  obtain ⟨F, _, hF⟩ := scalar f hf
  have eq : act (rep e.toMonoidHom) f = fun x ↦ ((F.comp e.toMonoidHom) (gen x)).toAdd := by
    rw [← funext hF]
    exact funext (rep_apply e.toMonoidHom F)
  rw [eq, rep_apply]
  simpa using hF y

/-! ### Uniform bounds

For fixed continuous `h` each row evaluates `h * f` for bounded continuous `f`.
Pointwise boundedness gives a uniform norm bound. Testing with a function that
takes prescribed signs on one finite support bounds the weighted absolute sums. -/

private def BoundedReals (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f : X → ℝ, Continuous f → ∃ C, ∀ x, ‖f x‖ ≤ C

private theorem bounded_of_cc [CountablyCompactSpace X] : BoundedReals X := by
  intro f hf
  have h := (isClosed_univ.isCountablyCompact.image hf.norm).isCompact
  obtain ⟨C, hC⟩ := h.bddAbove
  exact ⟨C, fun x ↦ hC (mem_image_of_mem _ (mem_univ x))⟩

private theorem uniform {a : X → Y →₀ ℤ} (ha : Good a) (hX : BoundedReals X)
    (h : Y → ℝ) (hh : Continuous h) :
    ∃ C : ℝ, ∀ x (f : Y →ᵇ ℝ), ‖f‖ ≤ 1 → |act a (fun y ↦ h y * f y) x| ≤ C := by
  let L : X → (Y →ᵇ ℝ) →L[ℝ] ℝ := fun x ↦
    ∑ y ∈ (a x).support, ((a x y : ℝ) * h y) • BoundedContinuousFunction.evalCLM ℝ y
  have he (x) (f : Y →ᵇ ℝ) : L x f = act a (fun y ↦ h y * f y) x := by
    simp [L, act, dot, mul_assoc]
  obtain ⟨C, hC⟩ := banach_steinhaus (g := L) (by
    intro f
    simp_rw [he]
    exact hX _ (ha _ (hh.mul f.continuous)))
  refine ⟨C, fun x f hf ↦ ?_⟩
  rw [← he, ← Real.norm_eq_abs]
  exact ((L x).le_opNorm f).trans ((mul_le_of_le_one_right (norm_nonneg _) hf).trans (hC x))

private theorem interpolate [T35Space Y] (s : Finset Y) (g : Y → ℝ)
    (hg : ∀ y, |g y| ≤ 1) :
    ∃ f : Y →ᵇ ℝ, ‖f‖ ≤ 1 ∧ ∀ y ∈ s, f y = g y := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp, by simp⟩
  | @insert y s hy ih =>
    obtain ⟨f, hf, he⟩ := ih
    obtain ⟨t, ht, hz, hone⟩ :=
      CompletelyRegularSpace.completely_regular y (↑s) s.finite_toSet.isClosed hy
    let v : C(Y, ℝ) := ⟨fun z ↦ (t z : ℝ) * f z + (1 - (t z : ℝ)) * g y, by fun_prop⟩
    have hv (z) : |v z| ≤ 1 := by
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_mul, abs_of_nonneg (t z).property.left,
        abs_of_nonneg (sub_nonneg.mpr (t z).property.right)]
      have h₁ := BoundedContinuousFunction.norm_coe_le_norm f z
      rw [Real.norm_eq_abs] at h₁
      exact (add_le_add (mul_le_of_le_one_right (t z).property.left (h₁.trans hf))
        (mul_le_of_le_one_right (sub_nonneg.mpr (t z).property.right) (hg y))).trans (by linarith)
    refine ⟨BoundedContinuousFunction.mkOfBound v 2 (fun z w ↦ ?_),
      (BoundedContinuousFunction.norm_le zero_le_one).mpr ?_, ?_⟩
    · rw [Real.dist_eq]
      exact (abs_sub _ _).trans (by linarith [hv z, hv w])
    · intro z
      rw [Real.norm_eq_abs]
      exact hv z
    · intro z hz'
      change v z = g z
      rcases Finset.mem_insert.mp hz' with rfl | h
      · simp [v, hz]
      · have ht' : t z = 1 := hone h
        simp [v, ht', he z h]

private theorem weighted [T35Space Y] {a : X → Y →₀ ℤ} (ha : Good a)
    (hX : BoundedReals X) (h : Y → ℝ) (hh : Continuous h) :
    ∃ C : ℝ, ∀ x, ∑ y ∈ (a x).support, |(a x y : ℝ) * h y| ≤ C := by
  obtain ⟨C, hC⟩ := uniform ha hX h hh
  refine ⟨C, fun x ↦ ?_⟩
  let g : Y → ℝ := fun y ↦ if (a x y : ℝ) * h y < 0 then -1 else 1
  obtain ⟨f, hf, he⟩ := interpolate (a x).support g (by intro y; unfold g; split <;> simp)
  refine le_trans ?_ (hC x f hf)
  apply le_trans _ (le_abs_self _)
  apply Finset.sum_le_sum
  intro y hy
  dsimp only
  rw [he y hy, ← mul_assoc]
  unfold g
  split
  · next h => simp [abs_of_neg h]
  · next h => simp [abs_of_nonneg (not_lt.mp h)]

omit [TopologicalSpace Y] in
private theorem positive_atom {a : Y →₀ ℤ} {y} (hy : y ∈ a.support) :
    1 ≤ |(a y : ℝ)| := by
  have : 1 ≤ |a y| := Int.one_le_abs (Finsupp.mem_support_iff.mp hy)
  exact_mod_cast this

/-- Every target point occurs in some row, so the weighted bounds imply
pseudocompactness of the target and allow us to bound the inverse rows as well. -/
private theorem bounded_target [T35Space Y] {a : X → Y →₀ ℤ} {b : Y → X →₀ ℤ}
    (ha : Good a) (hX : BoundedReals X)
    (he : ∀ f, Continuous f → ∀ y, act b (act a f) y = f y) :
    BoundedReals Y := by
  classical
  intro h hh
  obtain ⟨C, hC⟩ := weighted ha hX h hh
  refine ⟨C, fun y ↦ ?_⟩
  let s := (b y).support.biUnion fun x ↦ (a x).support
  have hy : y ∈ s := by
    by_contra hys
    obtain ⟨f, hf, hz, hone⟩ :=
      CompletelyRegularSpace.completely_regular y s s.finite_toSet.isClosed hys
    let g : Y → ℝ := fun z ↦ 1 - (f z : ℝ)
    have hzero : act b (act a g) y = 0 := by
      apply Finset.sum_eq_zero
      intro x hx
      change (b y x : ℝ) * act a g x = 0
      apply mul_eq_zero_of_right
      apply Finset.sum_eq_zero
      intro z hz'
      have hz1 : f z = 1 := hone (Finset.mem_biUnion.mpr ⟨x, hx, hz'⟩)
      simp [g, hz1]
    rw [he g (by unfold g; fun_prop)] at hzero
    simp [g, hz] at hzero
  obtain ⟨x, _, hx⟩ := Finset.mem_biUnion.mp hy
  have hb : |(a x y : ℝ) * h y| ≤ C :=
    (Finset.single_le_sum (f := fun z ↦ |(a x z : ℝ) * h z|)
      (fun z _ ↦ abs_nonneg _) hx).trans (hC x)
  rw [abs_mul] at hb
  rw [Real.norm_eq_abs]
  exact (le_mul_of_one_le_left (abs_nonneg _) (positive_atom hx)).trans hb

private theorem length_bound [T35Space Y] {a : X → Y →₀ ℤ} (ha : Good a)
    (hX : BoundedReals X) :
    ∃ N : ℕ, ∀ x, (a x).support.card ≤ N ∧ ∀ y ∈ (a x).support, |a x y| ≤ (N : ℤ) := by
  obtain ⟨C, hC⟩ := weighted ha hX (fun _ ↦ 1) continuous_const
  simp only [mul_one] at hC
  obtain ⟨N, hN⟩ := exists_nat_gt C
  refine ⟨N, fun x ↦ ⟨?_, ?_⟩⟩
  · have hc : ((a x).support.card : ℝ) ≤ (N : ℝ) := by
      refine le_trans ?_ ((hC x).trans hN.le)
      simpa using Finset.sum_le_sum (s := (a x).support) (f := fun _ ↦ (1 : ℝ))
        (g := fun y ↦ |(a x y : ℝ)|) (fun _ hy ↦ positive_atom hy)
    exact_mod_cast hc
  · intro y hy
    have hc : |(a x y : ℝ)| ≤ (N : ℝ) :=
      (Finset.single_le_sum (f := fun z ↦ |(a x z : ℝ)|)
        (fun z _ ↦ abs_nonneg _) hy).trans ((hC x).trans hN.le)
    exact_mod_cast hc

/-! ### Representing the rows with fixed widths and finite coefficient sets -/

private abbrev Coeff (N : ℕ) := Set.Icc (-(N : ℤ)) (N : ℤ)

omit [TopologicalSpace Y] in
private theorem pad [Nonempty Y] {a : Y →₀ ℤ} {N : ℕ} (hc : a.support.card ≤ N)
    (ha : ∀ y ∈ a.support, |a y| ≤ (N : ℤ)) :
    ∃ (v : Fin N → Y) (r : Fin N → Coeff N), ∀ f,
      dot a f = ∑ i, ((r i).val : ℝ) * f (v i) := by
  classical
  let e := a.support.equivFin.toEmbedding.trans (Fin.castLEEmb hc)
  let v : Fin N → Y := fun i ↦
    if h : i ∈ range e then h.choose.val else Classical.arbitrary Y
  let r : Fin N → Coeff N := fun i ↦
    if h : i ∈ range e then ⟨a h.choose.val, abs_le.mp (ha _ h.choose.property)⟩
    else ⟨0, by simp⟩
  refine ⟨v, r, fun f ↦ ?_⟩
  unfold dot
  rw [← Finset.sum_attach]
  change (∑ i : ↥a.support, (a i.val : ℝ) * f i.val) = _
  apply Fintype.sum_of_injective e e.injective
  · intro i hi
    simp only [r, dite_eq_right hi, Int.cast_zero, zero_mul]
  · intro i
    have h : e i ∈ range e := mem_range_self i
    have he : h.choose = i := e.injective h.choose_spec
    simp only [v, r, dite_eq_left h, he]

private theorem represent [Nonempty Y] [T35Space Y] {a : X → Y →₀ ℤ} (ha : Good a)
    (hX : BoundedReals X) :
    ∃ (N : ℕ) (v : X → Fin N → Y) (r : X → Fin N → Coeff N), ∀ x f,
      act a f x = ∑ i, ((r x i).val : ℝ) * f (v x i) := by
  obtain ⟨N, hN⟩ := length_bound ha hX
  choose v r h using fun x ↦ pad (hN x).1 (hN x).2
  exact ⟨N, v, r, h⟩

/-! ### Limits in the Stone–Čech compactification of the target -/

private def point (y : ℕ → Y) (p : Ultrafilter ℕ) : StoneCech Y :=
  Ultrafilter.extend (stoneCechUnit ∘ y) p

private theorem point_tendsto (y : ℕ → Y) (p : Ultrafilter ℕ) :
    Tendsto (stoneCechUnit ∘ y) p (𝓝 (point y p)) :=
  ultrafilter_extend_eq_iff.mp rfl

private theorem point_cont (y : ℕ → Y) : Continuous (point y) :=
  continuous_ultrafilter_extend _

private def Free (p : Ultrafilter ℕ) : Prop := (p : Filter ℕ) ≤ atTop

private theorem constant {I : Type} [Finite I] (a : ℕ → I) (p : Ultrafilter ℕ) :
    ∃ b, ∀ᶠ n in p, a n = b := by
  simp_rw [← Ultrafilter.frequently_iff_eventually]
  apply frequently_exists.mp
  exact (Eventually.of_forall fun n ↦ ⟨a n, rfl⟩).frequently

/-- Choose a free ultrafilter with as few coincidences as possible. Inequalities
persist on a neighborhood, so minimality fixes the whole pattern there. -/
private theorem stable {I : Type} [Finite I] (y : ℕ → Y) (z : I → ℕ → Y) :
    ∃ p, Free p ∧ ∀ᶠ q in 𝓝 p, Free q →
      ∀ i, point (z i) q = point y q ↔ point (z i) p = point y p := by
  classical
  let := Fintype.ofFinite I
  let E (p : Ultrafilter ℕ) := Finset.univ.filter fun i ↦ point (z i) p = point y p
  have h : ∃ p, Free p ∧ ∀ q, Free q → (E p).card ≤ (E q).card := by
    obtain ⟨u, hu⟩ := Ultrafilter.exists_le (atTop : Filter ℕ)
    have hex : ∃ n, ∃ p, Free p ∧ (E p).card = n := ⟨_, u, hu, rfl⟩
    obtain ⟨p, hp, he⟩ := Nat.find_spec hex
    exact ⟨p, hp, fun q hq ↦ he.symm ▸ Nat.find_min' hex ⟨q, hq, rfl⟩⟩
  obtain ⟨p, hp, hmin⟩ := h
  refine ⟨p, hp, ?_⟩
  have hs : ∀ᶠ q in 𝓝 p, ∀ i, point (z i) q = point y q → point (z i) p = point y p := by
    apply eventually_all.mpr
    intro i
    by_cases h : point (z i) p = point y p
    · exact Eventually.of_forall fun _ _ ↦ h
    have hn : ∀ᶠ q in 𝓝 p, point (z i) q ≠ point y q :=
      ((isClosed_eq (point_cont (z i)) (point_cont y)).isOpen_compl.mem_nhds h :
        {q | point (z i) q = point y q}ᶜ ∈ 𝓝 p)
    exact hn.mono fun _ hx hy ↦ (hx hy).elim
  filter_upwards [hs] with q hq hfree i
  have e : E q = E p := Finset.eq_of_subset_of_card_le
    (by
      intro j hj
      simp only [E, Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
      exact hq j hj) (hmin q hfree)
  simpa [E] using (show i ∈ E q ↔ i ∈ E p by rw [e])

/-- Any fixed coordinate can be made to converge by moving within that neighborhood.
This uses countable compactness only in the single space `X`. -/
private theorem in_neighborhood [CountablyCompactSpace X] (u : ℕ → X)
    {p : Ultrafilter ℕ} (hp : Free p) {P : Ultrafilter ℕ → Prop} (hP : ∀ᶠ q in 𝓝 p, P q) :
    ∃ q, Free q ∧ P q ∧ ∃ x, Tendsto u q (𝓝 x) := by
  obtain ⟨_, ⟨D, rfl⟩, hD, hs⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hP
  let F := (atTop : Filter ℕ) ⊓ 𝓟 D
  have hle : (p : Filter ℕ) ≤ F := le_inf hp (le_principal_iff.mpr hD)
  have : F.NeBot := neBot_of_le hle
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ
    (f := map u F) (le_principal_iff.mpr univ_mem)
  obtain ⟨q, hq, ht⟩ := mapClusterPt_iff_ultrafilter.mp hx
  exact ⟨q, hq.trans inf_le_left, hs (le_principal_iff.mp (hq.trans inf_le_right)), x, ht⟩

private theorem nearby {I : Type} (p : Ultrafilter ℕ) {a : ℕ → I} {b : I}
    (h : ∀ᶠ n in p, a n = b) : ∀ᶠ (q : Ultrafilter ℕ) in 𝓝 p, ∀ᶠ n in (q : Filter ℕ), a n = b :=
  (ultrafilter_isOpen_basic {n | a n = b}).mem_nhds h

private theorem test {I : Type} [Finite I] (y : ℕ → Y) (z : I → ℕ → Y)
    (p : Ultrafilter ℕ) (s : Finset Y)
    (hs : ∀ t ∈ s, stoneCechUnit t ≠ point y p) :
    ∃ f : StoneCech Y → ℝ, Continuous f ∧ f (point y p) = 1 ∧
      (∀ i, point (z i) p ≠ point y p → f (point (z i) p) = 0) ∧
      ∀ t ∈ s, f (stoneCechUnit t) = 0 := by
  let A := (range (fun i ↦ point (z i) p) \ {point y p}) ∪ stoneCechUnit '' s
  have ha : A.Finite := ((finite_range _).sdiff).union (s.finite_toSet.image _)
  have hy : point y p ∉ A := by
    rintro (h | ⟨t, ht, h⟩)
    · exact h.2 rfl
    · exact hs t ht h
  obtain ⟨g, hg, hz, hone⟩ :=
    CompletelyRegularSpace.completely_regular (point y p) A ha.isClosed hy
  refine ⟨fun t ↦ 1 - (g t : ℝ), by fun_prop, by simp [hz], ?_, ?_⟩
  · intro i hi
    have e : g (point (z i) p) = 1 := hone (.inl ⟨mem_range_self i, hi⟩)
    simp [e]
  · intro t ht
    have e : g (stoneCechUnit t) = 1 := hone (.inr (mem_image_of_mem _ ht))
    simp [e]

private theorem limit_sum {I : Type} [Fintype I] {p : Ultrafilter ℕ}
    {v : ℕ → ℝ} {w : I → ℕ → ℝ} {l : I → ℝ} {c : I → ℝ}
    (he : ∀ᶠ n in p, v n = ∑ i, c i * w i n)
    (ht : ∀ i, Tendsto (w i) p (𝓝 (l i))) :
    Tendsto v p (𝓝 (∑ i, c i * l i)) := by
  refine Tendsto.congr' (EventuallyEq.symm he) ?_
  exact tendsto_finsetSum Finset.univ fun i _ ↦ tendsto_const_nhds.mul (ht i)

/-! ### Huang's finite equalizer argument

Choose a common equality pattern and common coefficients. Test at one ultrafilter
with a function detecting the limit of the target sequence. This picks out a row
whose combined coefficient at that limit is nonzero. Move the ultrafilter so that
the corresponding source coordinate converges. If the new target limit were
outside the space, a second test function would force the combined coefficient
to vanish. -/

private theorem equalizer [T35Space X] [CountablyCompactSpace X] [T35Space Y] [Nonempty X]
    {a : X → Y →₀ ℤ} {b : Y → X →₀ ℤ} (ha : Good a) (hb : Good b)
    (he : ∀ f, Continuous f → ∀ y, act b (act a f) y = f y)
    (y : ℕ → Y) : ∃ u, MapClusterPt u atTop y := by
  classical
  have : Nonempty Y := ⟨y 0⟩
  obtain ⟨N, v, r, hv⟩ := represent hb (bounded_target ha bounded_of_cc he)
  obtain ⟨M, w, s, hw⟩ := represent ha bounded_of_cc
  let x := fun (i : Fin N) (n : ℕ) ↦ v (y n) i
  let z := fun (k : Fin N × Fin M) (n : ℕ) ↦ w (x k.1 n) k.2
  obtain ⟨p, hp, hs⟩ := stable y z
  obtain ⟨d, hd⟩ := constant (fun n ↦ r (y n)) p
  obtain ⟨c, hc⟩ := constant (fun n i ↦ s (x i n)) p
  let L := fun (i : Fin N) (q : Ultrafilter ℕ) (f : StoneCech Y → ℝ) ↦
    ∑ j, ((c i j).val : ℝ) * f (point (z (i, j)) q)
  have row (q : Ultrafilter ℕ) (hq : ∀ᶠ n in q, (fun i ↦ s (x i n)) = c)
      (f : StoneCech Y → ℝ) (hf : Continuous f) (i : Fin N) :
      Tendsto (fun n ↦ act a (f ∘ stoneCechUnit) (x i n)) q (𝓝 (L i q f)) := by
    apply limit_sum (w := fun j n ↦ f (stoneCechUnit (z (i, j) n)))
      (c := fun j ↦ ((c i j).val : ℝ)) (l := fun j ↦ f (point (z (i, j)) q))
    · filter_upwards [hq] with n hen
      rw [hw, show s (x i n) = c i from congrFun hen i]
      rfl
    · exact fun j ↦ (hf.tendsto _).comp (point_tendsto _ _)
  obtain ⟨f, hf, hfy, hfz, _⟩ := test y z p ∅ (by simp)
  have total : Tendsto (fun n ↦ f (stoneCechUnit (y n))) p
      (𝓝 (∑ i, ((d i).val : ℝ) * L i p f)) := by
    refine limit_sum (w := fun i n ↦ act a (f ∘ stoneCechUnit) (x i n)) ?_ (row p hc f hf)
    filter_upwards [hd] with n hen
    change (f ∘ stoneCechUnit) (y n) = _
    rw [← he _ (hf.comp continuous_stoneCechUnit), hv, show r (y n) = d from hen]
  have hsum := tendsto_nhds_unique total ((hf.tendsto _).comp (point_tendsto y p))
  rw [hfy] at hsum
  have hi : ∃ i, L i p f ≠ 0 := by
    by_contra! h
    simp [h] at hsum
  obtain ⟨i, hi⟩ := hi
  obtain ⟨q, hq, ⟨hpat, hcoef⟩, u, hu⟩ :=
    in_neighborhood (x i) hp (hs.and (nearby p hc))
  have hr : point y q ∈ range stoneCechUnit := by
    by_contra hn
    obtain ⟨g, hg, hgy, hgz, hga⟩ := test y z q (a u).support
      (fun t _ ht ↦ hn ⟨t, ht⟩)
    have hl : L i p f = L i q g := by
      apply Finset.sum_congr rfl
      intro j _
      by_cases hj : point (z (i, j)) p = point y p
      · rw [hj, (hpat hq (i, j)).mpr hj, hfy, hgy]
      · rw [hfz _ hj, hgz _ (mt (hpat hq (i, j)).mp hj)]
    have ht := ((ha _ (hg.comp continuous_stoneCechUnit)).tendsto u).comp hu
    apply hi
    rw [hl, tendsto_nhds_unique (row q hcoef g hg i) ht]
    apply Finset.sum_eq_zero
    intro t ht'
    exact mul_eq_zero_of_right _ (hga t ht')
  obtain ⟨t, ht⟩ := hr
  refine ⟨t, mapClusterPt_iff_ultrafilter.mpr ⟨q, hq, ?_⟩⟩
  rw [isEmbedding_stoneCechUnit.tendsto_nhds_iff, ht]
  exact point_tendsto y q

/-- Countable compactness is an M-invariant (Huang, Theorem 1.2). -/
public theorem countablyCompact_of_mEquivalent : MEquivalencePreservesCountableCompactness := by
  intro X Y _ _ _ _ h _
  obtain ⟨a, b, ha, hb, he⟩ := rows h
  apply isCountablyCompact_univ_iff.mp
  apply IsCountablyCompact.of_seq_clusterPt
  intro y _
  have : Nonempty X := by
    by_contra! hn
    have e := he (fun _ ↦ 1) continuous_const (y 0)
    have hz : (b (y 0)).support = ∅ := Finset.eq_empty_of_forall_notMem fun x ↦ isEmptyElim x
    simp [act, dot, hz] at e
  obtain ⟨u, hu⟩ := equalizer ha hb he y
  exact ⟨u, mem_univ _, hu⟩

end TopologyByExample.OpenProblems.Solutions.Equalizer
