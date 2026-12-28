/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.CompactCharacterDuality
import Mathlib.Algebra.Module.ZMod
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Topology.Baire.Lemmas

/-!
# The countable summand in an ω-bounded group of exponent four

In the proposed group the closure of the countable summand would be a
compact separable Boolean group. Its projection onto the countable summand
has sequentially closed kernel, since every member of the kernel is a
square and square roots of a sequence have compact closure.

A compact separable Boolean group is a cube indexed by a set of size at
most continuum. A homomorphism from such a cube to a countable group with
sequentially closed kernel has finite image. First restrict to countable
products using the patterns of a convergent sequence. Then split the
coordinate set successively by the bits of its injection into Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Squares

private def signs : Subgroup Circle where
  carrier := {z | z ^ 2 = 1}
  one_mem' := one_pow _
  mul_mem' := by
    intro x y hx hy
    exact (mul_pow x y 2).trans (by rw [show x ^ 2 = 1 from hx, show y ^ 2 = 1 from hy, one_mul])
  inv_mem' := by
    intro x hx
    exact (inv_pow x 2).trans (by rw [show x ^ 2 = 1 from hx, inv_one])

private theorem sign_cases {z : Circle} (h : z ^ 2 = 1) : z = 1 ∨ z = -1 := by
  have hc : (z : ℂ) ^ 2 = 1 := by rw [← Circle.coe_pow, h, Circle.coe_one]
  exact (sq_eq_one_iff.mp hc).imp (fun h ↦ Circle.ext h) fun h ↦ Circle.ext h

private def minus : signs := ⟨-1, show (-1 : Circle) ^ 2 = 1 by simp⟩

private theorem minus_ne : minus ≠ 1 := by
  intro h
  have he : (-1 : ℂ) = 1 := congrArg (fun z : signs ↦ (z.val : ℂ)) h
  norm_num at he

private theorem either (z : signs) : z = 1 ∨ z = minus :=
  (sign_cases z.property).imp Subtype.ext Subtype.ext

private instance : Finite signs :=
  (show (univ : Set signs).Finite from
    ((finite_singleton minus).insert 1).subset fun z _ ↦ either z).to_subtype
    |>.of_surjective Subtype.val (fun z ↦ ⟨⟨z, trivial⟩, rfl⟩)

private instance : DiscreteTopology signs := inferInstance

section Cube

variable {I Q : Type} [Group Q] [Countable Q]

private theorem eventually_one {M : Type} [Group M] [TopologicalSpace M]
    [IsTopologicalGroup M] [CompactSpace M] [FirstCountableTopology M]
    (φ : M →* Q) (hk : IsSeqClosed {x | φ x = 1})
    {u : ℕ → M} (hu : Tendsto u atTop (𝓝 1)) : ∀ᶠ n in atTop, φ (u n) = 1 := by
  have hc (q : Q) : IsClosed {x | φ x = q} := by
    by_cases h : ∃ x, φ x = q
    · obtain ⟨x, rfl⟩ := h
      simpa only [preimage_ofPred_eq, Pi.mul_apply, id_eq, map_mul, map_inv, mul_inv_eq_one] using
        hk.isClosed.preimage (continuous_id.mul (continuous_const (y := x⁻¹)))
    · rw [show {x | φ x = q} = ∅ from eq_empty_of_forall_notMem fun x hx ↦ h ⟨x, hx⟩]
      exact isClosed_empty
  obtain ⟨q, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hc
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨φ x, rfl⟩)
  have hx' : φ x = q := interior_subset hx
  have hu' : Tendsto (fun n ↦ u n * x) atTop (𝓝 x) := by
    simpa using hu.mul (tendsto_const_nhds (x := x))
  filter_upwards [hu'.eventually (mem_interior_iff_mem_nhds.mp hx)] with n hn
  change φ (u n * x) = q at hn
  rwa [map_mul, hx', mul_eq_right] at hn

private theorem null (φ : (I → signs) →* Q) (hk : IsSeqClosed {x | φ x = 1})
    (x : ℕ → I → signs) (hx : ∀ i, ∀ᶠ n in atTop, x n i = 1) :
    ∀ᶠ n in atTop, φ (x n) = 1 := by
  classical
  choose r hr using fun i ↦ eventually_atTop.1 (hx i)
  let f (i : I) := (Finset.range (r i)).filter fun n ↦ x n i ≠ 1
  let g : (Finset ℕ → signs) →* (I → signs) :=
    ⟨⟨fun y ↦ y ∘ f, rfl⟩, fun _ _ ↦ rfl⟩
  have hg : Continuous g := continuous_pi fun i ↦ continuous_apply (f i)
  let y (n : ℕ) (s : Finset ℕ) := if n ∈ s then minus else (1 : signs)
  have he (n : ℕ) : g (y n) = x n := by
    funext i
    change (if n ∈ f i then minus else 1) = x n i
    by_cases h : x n i = 1
    · simp [f, h]
    have hn : n < r i := lt_of_not_ge fun hn ↦ h (hr i n hn)
    simp [f, hn, (either _).resolve_left h, minus_ne]
  have hy : Tendsto y atTop (𝓝 1) := by
    refine tendsto_pi_nhds.mpr fun s ↦ tendsto_const_nhds.congr' ?_
    obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
    filter_upwards [eventually_gt_atTop m] with n hn
    exact (ite_eq_right (show n ∉ s from fun h ↦ hn.not_ge (hm h))).symm
  have hc : IsSeqClosed {x | (φ.comp g) x = 1} :=
    fun _ _ h hu ↦ hk h ((hg.tendsto _).comp hu)
  exact (eventually_one (φ.comp g) hc hy).mono fun n hn ↦ by
    simpa only [MonoidHom.comp_apply, he] using hn

private def values (φ : (I → signs) →* Q) (A : Set I) :=
  φ '' {x | ∀ i ∉ A, x i = 1}

omit [Countable Q] in
private theorem split (φ : (I → signs) →* Q) {A B C : Set I}
    (h : A ⊆ B ∪ C) (hb : (values φ B).Finite) (hc : (values φ C).Finite) :
    (values φ A).Finite := by
  classical
  refine ((hb.prod hc).image (fun p ↦ p.1 * p.2)).subset ?_
  rintro _ ⟨x, hx, rfl⟩
  let b (i : I) := if i ∈ B then x i else 1
  have hb' : φ b ∈ values φ B := ⟨b, fun i hi ↦ ite_eq_right hi, rfl⟩
  have hc' : φ (b⁻¹ * x) ∈ values φ C := by
    refine ⟨_, fun i hi ↦ ?_, rfl⟩
    by_cases hiB : i ∈ B
    · simp [b, hiB]
    have hiA : i ∉ A := fun hiA ↦ hi ((h hiA).resolve_left hiB)
    simp [b, hiB, hx i hiA]
  exact ⟨(φ b, φ (b⁻¹ * x)), ⟨hb', hc'⟩, by simp⟩

private theorem finite_cube (φ : (I → signs) →* Q)
    (hk : IsSeqClosed {x | φ x = 1}) {c : I → ℕ → Bool} (hc : Injective c) :
    (range φ).Finite := by
  classical
  by_contra h
  let P := {A : Set I // (values φ A).Infinite}
  have hu : (values φ univ).Infinite := by simpa [values] using h
  have step (n : ℕ) (A : P) : ∃ B : P, B.val ⊆ A.val ∧ ∀ i ∈ B.val, ∀ j ∈ B.val,
      c i n = c j n := by
    let D (t : Bool) := {i ∈ A.val | c i n = t}
    have : ∃ t, (values φ (D t)).Infinite := by
      by_contra! hf
      exact A.property (split φ (fun i hi ↦ by cases h : c i n <;> simp [D, hi, h])
        (hf false) (hf true))
    obtain ⟨t, ht⟩ := this
    exact ⟨⟨D t, ht⟩, fun _ hi ↦ hi.1, fun _ hi _ hj ↦ hi.2.trans hj.2.symm⟩
  choose next hn he using step
  let A : ℕ → P := Nat.rec ⟨univ, hu⟩ next
  have ha : Antitone fun n ↦ (A n).val := antitone_nat_of_succ_le fun n ↦ hn n (A n)
  let F : Set I := ⋂ n, (A n).val
  have hs : F.Subsingleton := fun i hi j hj ↦ hc (funext fun n ↦
    he n (A n) i (mem_iInter.mp hi (n + 1)) j (mem_iInter.mp hj (n + 1)))
  have hf : (values φ F).Finite := by
    let r (x : F → signs) : I → signs := fun i ↦ if h : i ∈ F then x ⟨i, h⟩ else 1
    let _ : Finite F := hs.finite.to_subtype
    refine (finite_range (φ ∘ r)).subset ?_
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨fun i ↦ x i, congrArg φ (funext fun i ↦ ?_)⟩
    by_cases hi : i ∈ F
    · simp [r, hi]
    simp [r, hi, hx _ hi]
  have get (n : ℕ) : ∃ x, (∀ i ∉ (A n).val \ F, x i = 1) ∧ φ x ≠ 1 := by
    by_contra! h
    refine (A n).property (split φ (B := (A n).val \ F) ?_ ?_ hf)
    · exact fun i hi ↦ or_iff_not_imp_right.mpr fun h ↦ ⟨hi, h⟩
    · refine (finite_singleton (1 : Q)).subset ?_
      rintro _ ⟨x, hx, rfl⟩
      exact h x hx
  choose x hx hne using get
  refine (null φ hk x ?_).exists.elim (fun n h ↦ hne n h)
  intro i
  by_cases hi : i ∈ F
  · exact Eventually.of_forall fun n ↦ hx n i fun h ↦ h.2 hi
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hi)
  exact (eventually_ge_atTop n).mono fun m hm ↦ hx m i fun h ↦ hn (ha hm h.1)

end Cube

private theorem eq_signs (x y : signs) (h : x = 1 ↔ y = 1) : x = y := by
  by_cases hx : x = 1
  · exact hx.trans (h.mp hx).symm
  exact ((either x).resolve_left hx).trans ((either y).resolve_left (mt h.mpr hx)).symm

private theorem finite_compact {A Q : Type} [CommGroup A] [TopologicalSpace A]
    [IsTopologicalGroup A] [CompactSpace A] [T2Space A] [SeparableSpace A]
    [Group Q] [Countable Q] (hA : ∀ a : A, a ^ 2 = 1) (φ : A →* Q)
    (hk : IsSeqClosed {a | φ a = 1}) : (range φ).Finite := by
  classical
  let D := ContinuousMonoidHom A Circle
  have hz (d : D) (a : A) : d a ^ 2 = 1 :=
    (map_pow d a 2).symm.trans (by rw [hA, map_one])
  have hD (d : D) : d ^ 2 = 1 :=
    ContinuousMonoidHom.ext fun a ↦ (ContinuousMonoidHom.pow_apply d 2 a).trans (hz d a)
  let _ : Module (ZMod 2) (Additive D) :=
    AddCommGroup.zmodModule fun d ↦ hD d.toMul
  let _ : Module (ZMod 2) (Additive signs) :=
    AddCommGroup.zmodModule fun z ↦ Subtype.ext z.toMul.property
  let I := Module.Free.ChooseBasisIndex (ZMod 2) (Additive D)
  let b := Module.Free.chooseBasis (ZMod 2) (Additive D)
  let χ (i : I) := (b i).toMul
  let E : A →* (I → signs) :=
    ⟨⟨fun a i ↦ ⟨χ i a, hz _ _⟩, funext fun i ↦ Subtype.ext (map_one (χ i))⟩,
      fun x y ↦ funext fun i ↦ Subtype.ext (map_mul (χ i) x y)⟩
  have hE : Continuous E :=
    continuous_pi fun i ↦ (χ i).continuous.subtype_mk fun a ↦ hz _ _
  have hi : Injective E := by
    intro x y he
    let ev (x : A) : Additive D →+ Additive signs :=
      ⟨⟨fun d ↦ Additive.ofMul ⟨d.toMul x, hz _ _⟩, rfl⟩, fun _ _ ↦ rfl⟩
    have h : (ev x).toZModLinearMap 2 = (ev y).toZModLinearMap 2 :=
      b.ext fun i ↦ congrArg Additive.ofMul (congrFun he i)
    apply CompactAbelian.evaluation_bijective.1
    exact PontryaginDual.ext fun d ↦ congrArg (fun z : Additive signs ↦ z.toMul.val)
      (DFunLike.congr_fun h (Additive.ofMul d))
  have hs : Surjective E := by
    intro v
    let P : Additive D →ₗ[ZMod 2] Additive signs :=
      b.constr (ZMod 2) (fun i ↦ Additive.ofMul (v i))
    let p : D →* Circle := signs.subtype.comp (AddMonoidHom.toMultiplicative P.toAddMonoidHom)
    obtain ⟨a, ha⟩ := CompactAbelian.exists_evaluation p
    refine ⟨a, funext fun i ↦ Subtype.ext ((ha (χ i)).symm.trans ?_)⟩
    exact congrArg (fun z : Additive signs ↦ z.toMul.val)
      (b.constr_basis (ZMod 2) (fun i ↦ Additive.ofMul (v i)) i)
  let e := MulEquiv.ofBijective E ⟨hi, hs⟩
  have hcont : Continuous e.symm :=
    (Continuous.homeoOfEquivCompactToT2 (f := e.toEquiv) hE).symm.continuous
  let code (i : I) (n : ℕ) := decide (E (denseSeq A n) i = 1)
  have hc : Injective code := by
    intro i j hij
    apply b.injective
    apply Additive.toMul.injective
    apply ContinuousMonoidHom.ext
    intro a
    refine congrFun ((denseRange_denseSeq A).equalizer (χ i).continuous (χ j).continuous
      (funext fun n ↦ ?_)) a
    exact congrArg Subtype.val (eq_signs (E (denseSeq A n) i) (E (denseSeq A n) j)
      (by simpa [code] using congrFun hij n))
  refine (finite_cube (φ.comp e.symm.toMonoidHom)
    (fun _ _ h hu ↦ hk h ((hcont.tendsto _).comp hu)) hc).subset ?_
  rintro _ ⟨a, rfl⟩
  exact ⟨e a, by simp⟩

open ArhangelskiiTkachenkoGroups2

private theorem impossible {G S : Type} [CommGroup G] [CommGroup S]
    [Countable S] [Infinite S] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (hb : IsOmegaBoundedSpace G) (i : S →* G) (p : G →* S) (hi : ∀ s, p (i s) = s)
    (hbool : ∀ s, i s ^ 2 = 1) (hsq : ∀ g, p (g ^ 2) = 1)
    (hlift : ∀ g, g ^ 2 = 1 → p g = 1 → ∃ x, x ^ 2 = g) : False := by
  let K := i.range.topologicalClosure
  let j (s : S) : K := ⟨i s, subset_closure (mem_range_self s)⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp (hb (range i) (countable_range _))
  have : SeparableSpace K := by
    refine ⟨range j, countable_range _, fun x ↦ closure_subtype.mpr ?_⟩
    rw [← range_comp]
    exact x.property
  have hK (x : K) : x ^ 2 = 1 := by
    apply Subtype.ext
    have hc : closure (range i) ⊆ {g | g ^ 2 = 1} := by
      refine closure_minimal ?_ (isClosed_eq (continuous_id.pow 2) continuous_const)
      rintro _ ⟨s, rfl⟩
      exact hbool s
    exact hc x.property
  let φ := p.comp K.subtype
  have hk : IsSeqClosed {x | φ x = 1} := by
    intro u y hu ht
    choose z hz using fun n ↦ hlift (u n).val (congrArg Subtype.val (hK _)) (hu n)
    have hc := hb (range z) (countable_range _)
    have hm := (hc.image (continuous_id.pow 2)).isClosed.mem_of_tendsto
      ((continuous_subtypeVal.tendsto _).comp ht)
      (Eventually.of_forall fun n ↦ ⟨z n, subset_closure (mem_range_self n), hz n⟩)
    obtain ⟨v, _, hv⟩ := hm
    change p y.val = 1
    change v ^ 2 = y.val at hv
    rw [← hv, hsq]
  exact infinite_univ ((finite_compact hK φ hk).subset (fun s _ ↦ ⟨j s, hi s⟩))

private def roots (I : Type) (m : ℕ) : Subgroup (I → Circle) where
  carrier := {f | (∀ i, f i ^ m = 1) ∧ {i | f i ≠ 1}.Finite}
  one_mem' := by simp
  mul_mem' := by
    rintro f g ⟨hf, hfs⟩ ⟨hg, hgs⟩
    refine ⟨fun i ↦ by simp [mul_pow, hf, hg], (hfs.union hgs).subset ?_⟩
    intro i hi
    contrapose hi
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hi
    simp [hi.1, hi.2]
  inv_mem' := by
    rintro f ⟨hf, hfs⟩
    exact ⟨fun i ↦ by simp [inv_pow, hf], by simpa using hfs⟩

private theorem direct (I : Type) (m : ℕ) : IsCyclicDirectSum I m (roots I m) :=
  ⟨(roots I m).subtype, Subtype.val_injective, Subtype.range_val⟩

private instance : Countable (roots ℕ 2) := by
  classical
  refine Function.Injective.countable (f := fun x : roots ℕ 2 ↦ x.property.2.toFinset) ?_
  intro x y h
  apply Subtype.ext
  funext i
  have hs : x.val i ≠ 1 ↔ y.val i ≠ 1 := by
    simpa using (Finset.ext_iff.mp h i)
  exact congrArg Subtype.val (eq_signs ⟨_, x.property.1 i⟩ ⟨_, y.property.1 i⟩
    (by rw [Subtype.ext_iff, Subtype.ext_iff]; exact not_iff_not.mp hs))

private instance : Infinite (roots ℕ 2) := by
  let e (n : ℕ) : roots ℕ 2 := ⟨fun i ↦ if i = n then -1 else 1,
    fun i ↦ by dsimp only; split <;> simp, (finite_singleton n).subset fun i h ↦ by
      by_contra hi
      exact h (ite_eq_right (show i ≠ n from hi))⟩
  refine Infinite.of_injective e ?_
  intro n m h
  by_contra hne
  exact minus_ne (Subtype.ext (by
    change (-1 : Circle) = 1
    simpa [e, hne] using congrFun (congrArg Subtype.val h) n))

private theorem lift_root {I : Type} (x : roots I 4) (hx : x ^ 2 = 1) :
    ∃ y : roots I 4, y ^ 2 = x := by
  classical
  let r (i : I) := if x.val i = 1 then 1 else Circle.exp ((x.val i : ℂ).arg / 2)
  have hr (i : I) : r i ^ 2 = x.val i := by
    unfold r
    split
    · simp_all
    rw [pow_two, ← Circle.exp_add, add_halves, Circle.exp_arg]
  have hr' (i : I) : r i ^ 4 = 1 := by
    rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, hr]
    exact congrFun (congrArg Subtype.val hx) i
  have hf : {i | r i ≠ 1}.Finite :=
    x.property.2.subset fun _ hi h ↦ hi (ite_eq_left h)
  exact ⟨⟨r, hr', hf⟩, Subtype.ext (funext hr)⟩

open Cardinal

/-- TBE-OP-3246. The proposed topology cannot exist, even in ZFC alone. -/
public theorem disproved : ¬ MAImpliesZ2OmegaPlusZ4ContinuumOmegaBounded := by
  intro h
  let I := ℕ → Bool
  let S := roots ℕ 2
  let T := roots I 4
  have hI : #I = 𝔠 := by rw [show I = (ℕ → Bool) from rfl, mk_arrow, mk_bool, mk_nat,
    lift_id, lift_id, two_power_aleph0]
  obtain ⟨t, ht, h₂, hb⟩ := h I (S × T) S T hI (direct _ _) (direct _ _) ⟨MulEquiv.refl _⟩
  have hs (s : S) : s ^ 2 = 1 := Subtype.ext (funext s.property.1)
  refine impossible hb ((MonoidHom.id S).prod 1) (MonoidHom.fst S T)
    (fun _ ↦ rfl) (fun s ↦ Prod.ext (hs s) (one_pow 2)) (fun g ↦ hs g.1) ?_
  rintro ⟨s, t⟩ hst (rfl : s = 1)
  obtain ⟨y, hy⟩ := lift_root t (congrArg Prod.snd hst)
  exact ⟨(1, y), Prod.ext (one_pow 2) hy⟩

end TopologyByExample.OpenProblems.Resolved.Squares
