/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Model
import TopologyByExample.OpenProblems.Resolved.FinalRows.Decode
import TopologyByExample.OpenProblems.Resolved.FinalRows.Parametrization
import TopologyByExample.OpenProblems.Resolved.FinalRows.Supported
import TopologyByExample.OpenProblems.Resolved.FinalRows.Labels
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017

/-!
# Simultaneous realization of Markov–Zariski closures below the continuum

Use the certified matrix model and delete countably many coordinates of the evaluation
homomorphism. Every such deletion leaves an injection. A diagonal sequence shows that for
each given subset, deleting a suitable countable set suffices to realize its closure as
a finite union of power equations. CH permits all the deletions at once.

The construction of the essential cyclic sum and the sequence selection adapt parts of
`FinalRows.Cyclic`, `FinalRows.Supported` and `FinalRows.EssentialOrder`, written by Codex
under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Function Cardinal
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Resolved.FinalRows

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4955

private theorem embed_sum {G A I : Type} [AddCommGroup G] [AddCommGroup A] [DivisibleBy A ℤ]
    (hg : #G ≤ #I) (a : ℕ → A) (ha : ∀ m, m ≠ 1 → addOrderOf (a m) = m) :
    ∃ e : G →+ (I →₀ A), Injective e := by
  classical
  let J := (Cardinal.ord #G).ToType
  have hj : #J = #G := by simp [J]
  obtain ⟨g⟩ := Cardinal.eq.mp hj
  obtain ⟨u⟩ := (Cardinal.le_def _ _).mp (hj.le.trans hg)
  let P (i : J) (f : ∀ j, j < i → G) (x : G) :=
    (∀ q : ℤ, q • x ∈ before i f → q • x = 0) ∧
      (x = g i ∨ ∃ q : ℤ, q • g i ≠ 0 ∧ q • g i ∈ before i f)
  have step (i : J) (f : ∀ j, j < i → G) : ∃ x, P i f x := by
    by_cases h : ∀ q : ℤ, q • g i ∈ before i f → q • g i = 0
    · exact ⟨g i, h, Or.inl rfl⟩
    push Not at h
    obtain ⟨q, hq, hne⟩ := h
    exact ⟨0, fun _ _ ↦ smul_zero _, Or.inr ⟨q, hne, hq⟩⟩
  obtain ⟨f, hf⟩ := MixedGroups.recursive_choice P fun i u _ ↦ step i u
  have he : Essential f := by
    intro x hx
    obtain ⟨i, rfl⟩ := g.surjective x
    rcases (hf i).2 with h | ⟨q, hn, hq⟩
    · refine ⟨1, by simpa using hx, ?_⟩
      rw [one_smul, ← h]
      exact AddSubgroup.subset_closure (mem_range_self _)
    refine ⟨q, hn, ?_⟩
    apply AddSubgroup.closure_mono _ hq
    rintro _ ⟨j, rfl⟩
    exact mem_range_self _
  let v (j : J) := if addOrderOf (f j) = 1 then 0 else a (addOrderOf (f j))
  have hv (j) : addOrderOf (f j) = addOrderOf (v j) := by
    unfold v
    split
    · rename_i h1
      rw [h1, addOrderOf_zero]
    · rename_i hn
      exact (ha _ hn).symm
  obtain ⟨e, hi, _⟩ := embed (fun i ↦ (hf i).1) he u v hv
  exact ⟨e, hi⟩

private theorem dense_away {I : Type} (M : Matrix I) {B : Set OmegaOne} (hB : B.Countable) :
    DenseRange (fun i : {i // i ∉ B} ↦ M.row i) := by
  classical
  intro x
  refine mem_closure_iff.mpr fun U hU hx ↦ ?_
  obtain ⟨F, P, hP, hs⟩ := isOpen_pi_iff.mp hU x hx
  obtain ⟨j, hj, he⟩ := M.columns B hB (fun _ _ ↦ false) F F.countable_toSet
  let V := {y : I → ℕ → Bool | y j 0 = true}
  have hv : IsOpen V := (isOpen_discrete {true}).preimage
    (show Continuous (fun y : I → ℕ → Bool ↦ y j 0) from
      (continuous_apply 0).comp (continuous_apply j))
  have hy : update x j (fun _ ↦ true) ∈ U ∩ V := by
    refine ⟨hs (fun i hi ↦ ?_), by simp [V]⟩
    rw [update_of_ne (show i ≠ j from fun e ↦ hj (e ▸ hi))]
    exact (hP i hi).2
  obtain ⟨i, hi, hi'⟩ := M.dense.exists_mem_open (hU.inter hv) ⟨_, hy⟩
  have hn : i ∉ B := by
    intro h
    have : M.row i j 0 = true := hi'
    simp [he i h] at this
  exact ⟨_, hi, ⟨⟨i, hn⟩, rfl⟩⟩

private theorem family {G : Type} [AddCommGroup G] (h : Forcing.FinalRows.Hypothesis)
    (hg : #G ≤ 2 ^ 𝔠) :
    ∃ χ : G →+ (OmegaOne → UnitAddCircle), DenseTails χ ∧
      ∀ B : Set OmegaOne, B.Countable → ∀ x y, (∀ i ∉ B, χ x i = χ y i) → x = y := by
  obtain ⟨I, hI, ⟨M⟩⟩ := Forcing.FinalRows.matrix_of_univ h.1 h.2
  obtain ⟨A, hA, hd, hcount, a, ha⟩ := exists_alphabet
  obtain ⟨C⟩ := characters A
  obtain ⟨e, he⟩ := embed_sum (hg.trans hI) a ha
  refine ⟨(eval C M).comp e, DenseTails.comp (denseTails_eval C M) he, ?_⟩
  intro B hB x y hxy
  let u (a : I →₀ A) (z : I → ℕ → Bool) := (Finsupp.liftAddHom fun i ↦ C.map (z i)) a
  have hc (a : I →₀ A) : Continuous (u a) :=
    continuous_finsetSum a.support fun i _ ↦ (C.continuous (a i)).comp (continuous_apply i)
  have heq : u (e x) = u (e y) :=
    (dense_away M hB).equalizer (hc _) (hc _) (funext fun i ↦ hxy _ i.property)
  exact he (eval_injective C M character_at (funext fun i ↦ congrFun heq (M.row i)))

variable {G : Type} [CommGroup G]

private abbrev Word (G : Type) := List (G ⊕ Bool)

private def runWord (w : Word G) (x z : G) : G := w.foldl (fun (acc : G) t =>
  acc * match t with
    | Sum.inl c => c
    | Sum.inr true => x
    | Sum.inr false => x⁻¹) z

private theorem word_cont [TopologicalSpace G] [IsTopologicalGroup G] (w : Word G)
    (z : G → G) (hz : Continuous z) : Continuous (fun x ↦ runWord w x (z x)) := by
  induction w generalizing z with
  | nil => exact hz
  | cons t w ih =>
    cases t with
    | inl c => exact ih _ (hz.mul (continuous_const (y := c)))
    | inr k =>
      cases k
      · exact ih _ (hz.mul continuous_id.inv)
      · exact ih _ (hz.mul continuous_id)

private theorem algebraic_closed [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    {A : Set G} (hA : IsAlgebraicSet A) : IsClosed A := by
  obtain ⟨F, rfl⟩ := hA
  refine isClosed_iInter fun S ↦ isClosed_iInter fun _ ↦
    S.finite_toSet.isClosed_biUnion fun w _ ↦ ?_
  exact isClosed_eq (word_cont w (fun _ ↦ 1) continuous_const) continuous_const

private def wall (p : ℕ × G) : Set G := {x | x ^ p.1 = p.2}

private theorem algebraic_walls (S : Finset (ℕ × G)) :
    IsAlgebraicSet (⋃ p ∈ S, wall p) := by
  classical
  let w (p : ℕ × G) : Word G := Sum.inl p.2⁻¹ :: List.replicate p.1 (Sum.inr true)
  have hv (n : ℕ) (x z : G) : runWord (List.replicate n (Sum.inr true)) x z = z * x ^ n := by
    induction n generalizing z with
    | zero => simp [runWord]
    | succ n ih =>
      rw [List.replicate_succ, pow_succ', ← mul_assoc]
      exact ih (z * x)
  have hw (p : ℕ × G) : wall p = {x | runWord (w p) x 1 = 1} := by
    ext x
    change x ^ p.1 = p.2 ↔ runWord (List.replicate p.1 (Sum.inr true)) x (1 * p.2⁻¹) = 1
    rw [hv, one_mul, inv_mul_eq_one, eq_comm]
  refine ⟨{S.image w}, ?_⟩
  change _ = ⋂ T ∈ ({S.image w} : Set (Finset (Word G))), ⋃ t ∈ T, {x | runWord t x 1 = 1}
  ext x
  simp [hw]

private abbrev Ch (G : Type) [CommGroup G] := Additive G →+ (OmegaOne → UnitAddCircle)

private def proj (χ : Ch G) (K : Set OmegaOne) :
    Additive G →+ ({i // i ∉ K} → UnitAddCircle) :=
  AddMonoidHom.pi fun i ↦ (Pi.evalAddMonoidHom _ i.val).comp χ

private def cl (χ : Ch G) (K : Set OmegaOne) (A : Set G) :=
  let p := fun x ↦ proj χ K (Additive.ofMul x)
  p ⁻¹' closure (p '' A)

private def Good (χ : Ch G) (A : Set G) : Prop :=
  ∃ J : Set OmegaOne, J.Countable ∧ ∀ K, J ⊆ K →
    ∃ S : Finset (ℕ × G), A ⊆ ⋃ p ∈ S, wall p ∧ (⋃ p ∈ S, wall p) ⊆ cl χ K A

private theorem good_finite {χ : Ch G} {A : Set G} (hA : A.Finite) : Good χ A := by
  classical
  refine ⟨∅, countable_empty, fun K _ ↦ ⟨hA.toFinset.image (fun x ↦ (1, x)), ?_, ?_⟩⟩
  · intro x hx
    refine mem_iUnion₂.mpr ⟨(1, x), Finset.mem_image.mpr ⟨x, hA.mem_toFinset.mpr hx, rfl⟩, ?_⟩
    exact pow_one _
  intro x hx
  obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp hx
  obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hp
  have he : x ^ 1 = y := h
  rw [pow_one] at he
  exact subset_closure ⟨y, hA.mem_toFinset.mp hy, by rw [he]⟩

private theorem good_cover {χ : Ch G} {A : Set G} (F : Set (Set G)) (hF : F.Finite)
    (hs : ∀ B ∈ F, B ⊆ A) (h : ∀ B ∈ F, Good χ B) (ha : A ⊆ ⋃₀ F) : Good χ A := by
  classical
  let := hF.fintype
  choose J hj hc using fun B : F ↦ h B.val B.property
  refine ⟨⋃ B, J B, countable_iUnion hj, fun K hk ↦ ?_⟩
  choose S hu hv using fun B ↦ hc B K ((subset_iUnion J B).trans hk)
  refine ⟨Finset.univ.biUnion S, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨B, hb, hxb⟩ := ha hx
    obtain ⟨p, hp, he⟩ := mem_iUnion₂.mp (hu ⟨B, hb⟩ hxb)
    exact mem_iUnion₂.mpr ⟨p, Finset.mem_biUnion.mpr ⟨_, Finset.mem_univ _, hp⟩, he⟩
  obtain ⟨p, hp, he⟩ := mem_iUnion₂.mp hx
  obtain ⟨B, _, hb⟩ := Finset.mem_biUnion.mp hp
  have hcl := hv B (mem_iUnion₂.mpr ⟨p, hb, he⟩)
  exact closure_mono (image_mono (hs _ B.property)) hcl

private theorem regular_good {χ : Ch G} (hd : DenseTails χ) {m : ℕ} {s : ℕ → G}
    {A : Set G} (hs : ∀ n, s n ∈ A) (a : Additive G)
    (hr : MixedGroups.Regular m (fun n ↦ Additive.ofMul (s n) - a)) :
    Good χ (A ∩ wall (m, (m • a).toMul)) := by
  classical
  obtain ⟨J, hj, hsim⟩ := hd _ hr
  refine ⟨J, hj, fun K hK ↦ ⟨{(m, (m • a).toMul)}, ?_, ?_⟩⟩
  · simp
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  intro x hx
  have hw (y : G) : y ∈ wall (m, (m • a).toMul) ↔ m • (Additive.ofMul y - a) = 0 := by
    change y ^ m = (m • a).toMul ↔ _
    rw [smul_sub, sub_eq_zero, ← ofMul_pow, ← Additive.ofMul.injective.eq_iff
      (a := y ^ m) (b := (m • a).toMul)]
    rfl
  let z := χ (Additive.ofMul x - a)
  have hz (i : OmegaOne) : m • z i = 0 := by
    change (m • χ (Additive.ofMul x - a)) i = _
    rw [← map_nsmul, (hw x).mp hx, map_zero]
    rfl
  let r := proj χ K
  change r (Additive.ofMul x) ∈ closure
    ((fun y ↦ r (Additive.ofMul y)) '' (A ∩ wall (m, (m • a).toMul)))
  apply mem_closure_iff_nhds.mpr
  intro V hV
  have hW : (fun t ↦ t + r a) ⁻¹' V ∈ 𝓝 (r (Additive.ofMul x - a)) := by
    apply (continuous_id.add continuous_const).continuousAt.preimage_mem_nhds
    simpa [map_sub] using hV
  rw [nhds_pi] at hW
  obtain ⟨F, U, hu, hsub⟩ := Filter.mem_pi'.mp hW
  let W (i : OmegaOne) := if h : i ∉ K then U ⟨i, h⟩ else univ
  have hm (i : OmegaOne) : W i ∈ 𝓝 (z i) := by
    unfold W
    split
    next h => exact hu ⟨i, h⟩
    next => exact univ_mem
  have hf : ∀ i ∈ F.image Subtype.val, i ∉ J := by
    intro i hi
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
    exact fun hj ↦ j.property (hK hj)
  obtain ⟨n, hn⟩ := (hsim _ hf z hz W hm).exists
  have hn' : r (Additive.ofMul (s n) - a) ∈ (fun t ↦ t + r a) ⁻¹' V := by
    refine hsub (fun i hi ↦ ?_)
    have hh := hn i.val (Finset.mem_image.mpr ⟨i, hi, rfl⟩)
    unfold W at hh
    rw [dite_eq_left i.property] at hh
    exact hh
  rw [mem_preimage, map_sub, sub_add_cancel] at hn'
  exact ⟨_, hn', s n, ⟨hs n, (hw _).mpr (hr.kill n)⟩, rfl⟩

private theorem all_good {χ : Ch G} (hd : DenseTails χ) (A : Set G) : Good χ A := by
  classical
  by_contra hbad
  let slice (x : G) (q : ℕ) := A ∩ wall (q, x ^ q)
  let R (x y : ℕ × G) := x.1 < y.1 ∧ ∀ q ≤ y.1,
    Good χ (slice x.2 q) → y.2 ^ q ≠ x.2 ^ q
  have step (S : Finset (ℕ × G)) (_ : ∀ x ∈ S, x.2 ∈ A) :
      ∃ y : ℕ × G, y.2 ∈ A ∧ ∀ x ∈ S, R x y := by
    let k := S.sup Prod.fst + 1
    let F := (fun p : (ℕ × G) × ℕ ↦ slice p.1.2 p.2) ''
      ((S : Set (ℕ × G)) ×ˢ Iic k)
    have hF : F.Finite := (S.finite_toSet.prod (finite_Iic _)).image _
    have hn : ¬ A ⊆ ⋃₀ {B ∈ F | Good χ B} := by
      apply mt (good_cover _ (hF.sep _) ?_ (fun _ h ↦ h.2))
      · exact hbad
      · rintro B ⟨⟨p, _, rfl⟩, _⟩
        exact inter_subset_left
    obtain ⟨y, hy, hh⟩ := not_subset.mp hn
    refine ⟨(k, y), hy, fun x hx ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hx), ?_⟩⟩
    intro q hq hg he
    exact hh ⟨slice x.2 q, ⟨⟨(x, q), ⟨hx, hq⟩, rfl⟩, hg⟩, hy, he⟩
  obtain ⟨f, hf, hrel⟩ := exists_seq_of_forall_finset_exists (fun x ↦ x.2 ∈ A) R step
  have hm : StrictMono fun n ↦ (f n).1 := fun _ _ h ↦ (hrel _ _ h).1
  have hne (i j : ℕ) (hij : i < j) : (f j).2 ≠ (f i).2 := by
    have hf' : (slice (f i).2 1).Finite := by
      refine (finite_singleton (f i).2).subset (fun x hx ↦ ?_)
      simpa using (show x ^ 1 = (f i).2 ^ 1 from hx.2)
    simpa only [pow_one] using (hrel _ _ hij).2 1
      ((show 1 ≤ j by omega).trans (hm.id_le j)) (good_finite hf')
  obtain ⟨φ, a, m, hr⟩ := MixedGroups.regular_subsequence (fun i ↦ Additive.ofMul (f i).2)
    (Additive.ofMul.injective.comp (fun i j h ↦ le_antisymm
      (not_lt.mp fun h' ↦ hne j i h' h) (not_lt.mp fun h' ↦ hne i j h' h.symm)))
  have hs := regular_good hd (s := fun i ↦ (f (φ i)).2) (fun i ↦ hf (φ i)) a hr
  have hk (i : ℕ) : (f (φ i)).2 ^ m = (m • a).toMul := by
    apply Additive.ofMul.injective
    rw [ofMul_pow]
    exact sub_eq_zero.mp ((smul_sub _ _ _).symm.trans (hr.kill i))
  obtain ⟨n, hn⟩ := (φ.injective.nat_tendsto_atTop.eventually
    (eventually_ge_atTop (max (φ 0 + 1) m))).exists
  rw [← hk 0] at hs
  exact (hrel (φ 0) (φ n) ((le_max_left _ _).trans hn)).2 m
    (((le_max_right _ _).trans hn).trans (hm.id_le _)) hs ((hk n).trans (hk 0).symm)

/-- TBE-OP-4955, the affirmative consistency direction. The joint matrix and CH model
realizes the Markov–Zariski closures of each family of the stated size. -/
public theorem proved (h : Forcing.FinalRows.Hypothesis) :
    DikranjanShakhmatovRealisingAbelianZariskiClosuresLtContinuum := by
  intro G _ hg ℰ hℰ
  rw [h.1, lt_aleph_one_iff, mk_le_aleph0_iff] at hℰ
  obtain ⟨χ, hd, hi⟩ := family (G := Additive G) h hg
  choose J hJ hgood using fun A : ℰ ↦ all_good hd A.val
  let K := ⋃ A, J A
  have hK : K.Countable := countable_iUnion hJ
  let p := proj χ K
  let t := TopologicalSpace.induced (fun x : G ↦ p (Additive.ofMul x)) inferInstance
  have hp : @IsPrecompactGroup G _ t :=
    Solutions.TbeOp1944.SigmaProduct.isPrecompactGroup_induced p
  have hinj : Injective (fun x : G ↦ p (Additive.ofMul x)) := by
    intro x y he
    exact Additive.ofMul.injective (hi K hK _ _ fun i hi ↦ congrFun he ⟨i, hi⟩)
  have ht : @T2Space G t := @T2Space.of_injective_continuous G _ t _ _ _ hinj
    continuous_induced_dom
  refine ⟨t, hp, ht, fun A ha ↦ ?_⟩
  let : TopologicalSpace G := t
  have : IsTopologicalGroup G := hp.1
  have : T2Space G := ht
  apply subset_antisymm
  · exact subset_sInter fun F hF ↦ closure_minimal hF.1 (algebraic_closed hF.2)
  obtain ⟨S, hs, hcl⟩ := hgood ⟨A, ha⟩ K (subset_iUnion J _)
  have hind : IsInducing (fun x : G ↦ p (Additive.ofMul x)) := ⟨rfl⟩
  change _ ⊆ closure A
  rw [hind.closure_eq_preimage_closure_image]
  apply Subset.trans _ hcl
  exact sInter_subset_of_mem ⟨hs, algebraic_walls S⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp4955
