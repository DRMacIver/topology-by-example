/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Algebra.Field.ZMod
public import TopologyByExample.Theorems.Consolidated.TbeOp0838
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin024
import TopologyByExample.Theorems.SparseTwin088
import Mathlib.Analysis.Real.Cardinality

/-!
# Matching additive observations of a pattern matrix

Generalising the group and matching arguments of TBE-OP-0677, any countable additive
alphabet works. An observation in a strictly smaller group cannot distinguish a column
from some replacement nonzero outside the root. This lets one match entire tuples at once.

The original proof was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster. This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.OpenProblems.Solutions.PatternGroups

open TbeOp0838

variable {V W : Type} [AddCommGroup V] [AddCommGroup W]

/-- An observation with smaller range cannot detect every constant change on the
zero positions outside the root. The support of the change can be infinite. -/
theorem replace_column {I : Type} (hlt : #W < #V) (f : (I → V) →+ W)
    (R : Set I) (x : I → V) :
    ∃ y, EqOn y x R ∧ (∀ i ∉ R, y i ≠ 0) ∧ f y = f x := by
  classical
  let d (v : V) (i : I) := if i ∈ R ∨ x i ≠ 0 then 0 else v
  have hn : ¬Function.Injective (fun v ↦ f (d v)) :=
    fun h ↦ hlt.not_ge (mk_le_of_injective h)
  obtain ⟨v, w, he, hne⟩ := Function.not_injective_iff.mp hn
  refine ⟨x + (d v - d w), ?_, ?_, ?_⟩
  · intro i hi
    simp [d, hi]
  · intro i hi
    by_cases hz : x i = 0
    · simpa [d, hi, hz] using sub_ne_zero.mpr hne
    · simp [d, hz]
  · change f (d v) = f (d w) at he
    rw [map_add, map_sub, he, sub_self, add_zero]

variable (q : unitInterval → {v : V // v ≠ 0}) (c : Index → Index → unitInterval)

/-- Columns vanish on and below the diagonal. -/
def column (β α : Index) : V := if α < β then q (c α β) else 0

private theorem countable_table {A B : Type} [Countable A] [Countable B] :
    #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right (mk_le_aleph0.trans aleph0_lt_continuum.le)).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le)

/-- An earlier point agrees with a later point on all the later point's tests. -/
theorem match_points [Countable V] [Countable W] (hq : Function.Surjective q)
    (hc : Patterns c) (hlt : #W < #V) (f : Index → (Index → V) →+ W)
    (H : Index → Set Index) (hH : ∀ i, (H i).Countable)
    (hf : ∀ i u v, EqOn u v (H i) → f i u = f i v)
    (F : Index → Set Index) (hF : ∀ i, (F i).Countable) :
    ∃ i j, i < j ∧ ∀ β ∈ F j, f i (column q c β) = f j (column q c β) := by
  classical
  let U (i : Index) := insert i (H i ∪ F i)
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, hcross⟩ :=
    hc U (fun i ↦ ((hH i).union (hF i)).insert i) (fun _ ↦ mem_insert _ _)
  have := hr.to_subtype
  let J := ↥R ⊕ P
  let b (i : Index) : J → Index := Sum.elim Subtype.val (a i)
  choose y hy hn he using fun i β ↦ replace_column hlt (f i) R (column q c β)
  let values (i : Index) (s : J) := f i (column q c (b i s))
  let matrix (i : Index) (p : J × J) := y i (b i p.1) (b i p.2)
  let test (i : Index) := (values i, matrix i)
  have hcard : #((J → W) × (J × J → V)) < L := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_of_le aleph0_lt_continuum.le countable_table countable_table).trans_lt
      ((Order.lt_succ 𝔠).trans ((Order.lt_succ K).trans (Order.lt_succ M)))
  obtain ⟨⟨v, z⟩, hs⟩ := thin ht test hcard
  have enc (v : V) : ∃ r : unitInterval, v ≠ 0 → (q r).val = v := by
    by_cases hv : v = 0
    · exact ⟨0, fun h ↦ (h hv).elim⟩
    obtain ⟨r, hr⟩ := hq ⟨v, hv⟩
    exact ⟨r, fun _ ↦ congrArg Subtype.val hr⟩
  choose e henc using enc
  let m (u p : P) := e (z (.inr p, .inr u))
  obtain ⟨i, hi, j, hj, hij, hm⟩ := hcross _ inter_subset_left hs m
  have hvi : values i = v := congrArg Prod.fst (show test i = (v, z) from hi.2)
  have hvj : values j = v := congrArg Prod.fst (show test j = (v, z) from hj.2)
  have hzi : matrix i = z := congrArg Prod.snd (show test i = (v, z) from hi.2)
  have hzj : matrix j = z := congrArg Prod.snd (show test j = (v, z) from hj.2)
  have hv := congrFun (hvi.trans hvj.symm)
  refine ⟨i, j, hij, ?_⟩
  intro β hβ
  have hb : β ∈ U j := mem_insert_of_mem _ (Or.inr hβ)
  rw [(ha j hj.1).1] at hb
  rcases hb with h | ⟨p, rfl⟩
  · exact hv (.inl ⟨β, h⟩)
  refine Eq.trans ?_ (hv (.inr p))
  change f i (column q c (a j p)) = f i (column q c (a i p))
  rw [← he i (a i p)]
  apply hf
  intro α hα
  have hu : α ∈ U i := mem_insert_of_mem _ (Or.inl hα)
  rw [(ha i hi.1).1] at hu
  rcases hu with hr' | ⟨u, rfl⟩
  · exact ((hy j (a j p) hr').symm).trans
      (congrFun (hzj.trans hzi.symm) (.inr p, .inl ⟨α, hr'⟩))
  have hne : a i u ∉ R := fun h ↦ ((ha i hi.1).2.2 u).not_gt (hR i hi.1 _ h)
  rw [column, ite_eq_left (hm u p).1, (hm u p).2]
  unfold m
  rw [← hzi]
  exact henc _ (hn i (a i p) (a i u) hne)

/-- The elements represented by additive functionals depending only on rows in `S`. -/
def piece (S : Set Index) : Set (Index → ZMod 2) :=
  {x | ∃ f : (Index → V) →+ ZMod 2,
    (∀ u v, EqOn u v S → f u = f v) ∧ ∀ β, x β = f (column q c β)}

/-- Enlarging a support preserves every represented group element. -/
theorem piece_mono {R S : Set Index} (h : R ⊆ S) : piece q c R ⊆ piece q c S := by
  rintro x ⟨f, hf, he⟩
  exact ⟨f, fun u v huv ↦ hf u v (huv.mono h), he⟩

/-- The defining equations on functionals are closed in the topology of pointwise
convergence. Evaluating at the columns preserves compactness. -/
theorem compact_piece (S : Set Index) : IsCompact (piece q c S) := by
  let F : Set ((Index → V) → ZMod 2) :=
    {f | (∀ u v, f (u + v) = f u + f v) ∧ (∀ u v, EqOn u v S → f u = f v)}
  have hF : IsClosed F := by
    have eval (u : Index → V) : Continuous fun f : (Index → V) → ZMod 2 ↦ f u :=
      continuous_apply u
    simp only [F, ofPred_and, ofPred_forall]
    refine IsClosed.inter ?_ ?_
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦
        isClosed_eq (eval _) ((eval u).add (eval v)))
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦
        isClosed_eq (eval u) (eval v))
  let ev := fun f : (Index → V) → ZMod 2 ↦ fun β ↦ f (column q c β)
  have he : piece q c S = ev '' F := by
    ext x
    constructor
    · rintro ⟨f, hf, hx⟩
      exact ⟨f, ⟨map_add f, hf⟩, (funext hx).symm⟩
    · rintro ⟨f, ⟨ha, hf⟩, rfl⟩
      exact ⟨AddMonoidHom.mk' f ha, hf, fun _ ↦ rfl⟩
  rw [he]
  exact hF.isCompact.image (continuous_pi fun _ ↦ continuous_apply _)

/-- The union of the compact pieces over countable supports. -/
def subgroup : AddSubgroup (Index → ZMod 2) where
  carrier := {x | ∃ S : Set Index, S.Countable ∧ x ∈ piece q c S}
  zero_mem' := ⟨∅, countable_empty, 0, fun _ _ _ ↦ rfl, fun _ ↦ rfl⟩
  neg_mem' := by
    rintro x ⟨S, hs, f, hf, hx⟩
    exact ⟨S, hs, -f, fun u v h ↦ congrArg Neg.neg (hf u v h),
      fun β ↦ congrArg Neg.neg (hx β)⟩
  add_mem' := by
    rintro x y ⟨S, hs, f, hf, hx⟩ ⟨T, ht, g, hg, hy⟩
    refine ⟨S ∪ T, hs.union ht, f + g, fun u v huv ↦ ?_, fun β ↦ congrArg₂ (· + ·) (hx β) (hy β)⟩
    exact congrArg₂ (· + ·) (hf u v (huv.mono subset_union_left))
      (hg u v (huv.mono subset_union_right))

/-- The Boolean group with its subspace topology. -/
abbrev G := ↥(subgroup q c)

/-- Every countable set lies in a compact piece. -/
theorem omegaBounded (A : Set (G q c)) (hA : A.Countable) : IsCompact (closure A) := by
  have := hA.to_subtype
  choose S hs hx using fun x : A ↦
    (show ∃ S : Set Index, S.Countable ∧ x.val.val ∈ piece q c S from x.val.property)
  let T := ⋃ x : A, S x
  have ht : T.Countable := countable_iUnion hs
  let C : Set (G q c) := Subtype.val ⁻¹' piece q c T
  have hc : IsCompact C := by
    apply IsEmbedding.subtypeVal.isCompact_iff.mpr
    have he : Subtype.val '' C = piece q c T := by
      refine Subset.antisymm (image_preimage_subset _ _) ?_
      exact fun x h ↦ ⟨⟨x, T, ht, h⟩, h, rfl⟩
    rw [he]
    exact compact_piece q c T
  have ha : A ⊆ C := fun x h ↦ piece_mono q c (subset_iUnion S ⟨x, h⟩) (hx ⟨x, h⟩)
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal ha hc.isClosed)

/-- Countable compactness follows from the compactness of countable closures. -/
theorem countablyCompact : CountablyCompactSpace (G q c) :=
  countablyCompactSpace_of_omegaBounded (omegaBounded q c)

/-- Every neighbourhood contains all group elements agreeing with its centre
on a suitable finite set of coordinates. -/
theorem finite_test {U : Set (G q c)} (hu : IsOpen U) {x : G q c} (hx : x ∈ U) :
    ∃ F : Finset Index, ∀ y : G q c, EqOn y.val x.val F → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, u, h, hf⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨F, fun y hy ↦ hf ?_⟩
  intro j hj
  rw [hy hj]
  exact (h j hj).2

variable {k : ℕ}

private def bits (x : Fin k → G q c) (β : Index) : Fin k → ZMod 2 := fun i ↦ (x i).val β

private theorem power_test {U : Set (Fin k → G q c)} (hu : IsOpen U)
    {x : Fin k → G q c} (hx : x ∈ U) :
    ∃ F : Finset Index, ∀ y, EqOn (bits q c y) (bits q c x) F → y ∈ U := by
  classical
  obtain ⟨s, u, h, hs⟩ := isOpen_pi_iff.mp hu x hx
  choose F hF using fun i : ↥s ↦ finite_test q c (h i i.property).1 (h i i.property).2
  refine ⟨Finset.univ.biUnion F, fun y hy ↦ hs ?_⟩
  intro i hi
  refine hF ⟨i, hi⟩ (y i) ?_
  intro β hb
  exact congrFun (hy (Finset.mem_biUnion.mpr ⟨⟨i, hi⟩, Finset.mem_univ _, hb⟩)) i

private theorem closure_iff {A : Set (Fin k → G q c)} {x : Fin k → G q c} :
    x ∈ closure A ↔ ∀ F : Finset Index, ∃ y ∈ A, EqOn (bits q c y) (bits q c x) F := by
  classical
  constructor
  · intro hx F
    let U (β : Index) := {y | bits q c y β = bits q c x β}
    have hu (β : Index) : IsOpen (U β) := by
      have he : Continuous fun x : G q c ↦ x.val β :=
        (continuous_apply β).comp continuous_subtypeVal
      exact (isOpen_discrete ({bits q c x β} : Set (Fin k → ZMod 2))).preimage
        (continuous_pi fun i ↦ he.comp (continuous_apply i))
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ (isOpen_biInter_finset (s := F)
      fun β _ ↦ hu β) (mem_iInter₂.mpr fun _ _ ↦ rfl)
    exact ⟨y, ha, fun {_} hb ↦ mem_iInter₂.mp hy _ hb⟩
  intro h
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨F, hf⟩ := power_test q c hu hx
  obtain ⟨y, hy, he⟩ := h F
  exact ⟨y, hf y he, hy⟩

/-- All finite powers have tightness bounded by the number of columns. -/
theorem powerBound (k : ℕ) : topTightness (Fin k → G q c) ≤ L := by
  apply csInf_le'
  intro A x hx
  choose y hy he using (closure_iff q c).mp hx
  refine ⟨range y, range_subset_iff.mpr hy, mk_range_le.trans ?_, (closure_iff q c).mpr ?_⟩
  · rw [mk_finset_of_infinite, mk_ix]
  · exact fun F ↦ ⟨y F, mem_range_self F, he F⟩

private theorem power_match [Countable V] (hq : Function.Surjective q) (hc : Patterns c)
    (hlt : #(Fin k → ZMod 2) < #V) (x : Index → Fin k → G q c)
    (F : Index → Finset Index) :
    ∃ i j, i < j ∧ EqOn (bits q c (x i)) (bits q c (x j)) (F j) := by
  choose H hH hx using fun i t ↦
    (show ∃ S : Set Index, S.Countable ∧ (x i t).val ∈ piece q c S from (x i t).property)
  choose f hf hfx using hx
  let g (i : Index) := AddMonoidHom.pi (f i)
  have hg (i : Index) (u v : Index → V) (h : EqOn u v (⋃ t, H i t)) : g i u = g i v :=
    funext fun t ↦ hf i t u v (h.mono (subset_iUnion _ t))
  obtain ⟨i, j, hij, he⟩ := match_points q c hq hc hlt g _ (fun i ↦ countable_iUnion (hH i))
    hg (fun i ↦ F i) (fun i ↦ (F i).countable_toSet)
  refine ⟨i, j, hij, ?_⟩
  intro β hb
  funext t
  exact (hfx i t β).trans ((congrFun (he β hb) t).trans (hfx j t β).symm)

/-- Every subset admits a dense subset of size at most the second successor
of the continuum. -/
theorem small_dense_set [Countable V] (hq : Function.Surjective q) (hc : Patterns c)
    (hlt : #(Fin k → ZMod 2) < #V) (A : Set (Fin k → G q c)) :
    ∃ B ⊆ A, #B ≤ M ∧ A ⊆ closure B := by
  by_contra h
  have step (i : Index) (g : Iio i → A) :
      ∃ x : A, x.val ∉ closure (range fun j ↦ (g j).val) := by
    by_contra! hall
    refine h ⟨_, ?_, mk_range_le.trans (mk_Iio_succ_le i), fun a ha ↦ hall ⟨a, ha⟩⟩
    rintro _ ⟨j, rfl⟩
    exact (g j).property
  let next (i : Index) (g : ∀ j : Index, j < i → A) :=
    (step i fun j ↦ g j.val j.property).choose
  let x : Index → A := wellFounded_lt.fix next
  have sep (i : Index) : (x i).val ∉ closure (range fun j : Iio i ↦ (x j).val) := by
    have hx : x i = next i (fun j _ ↦ x j) := wellFounded_lt.fix_eq next i
    rw [hx]
    exact (step i (fun j ↦ x j)).choose_spec
  choose F hF using fun i ↦
    power_test q c isClosed_closure.isOpen_compl (show (x i).val ∈ _ from sep i)
  obtain ⟨i, j, hij, he⟩ := power_match q c hq hc (k := k) hlt (fun i ↦ (x i).val) F
  exact hF j _ he (subset_closure (mem_range_self (⟨i, hij⟩ : Iio j)))

/-- A relatively dense subset of the given set suffices to test closure. -/
theorem tightness_le [Countable V] (hq : Function.Surjective q) (hc : Patterns c)
    (hlt : #(Fin k → ZMod 2) < #V) : topTightness (Fin k → G q c) ≤ M := by
  apply csInf_le'
  intro A x hx
  obtain ⟨B, hB, hb, ha⟩ := small_dense_set q c hq hc hlt A
  exact ⟨B, hB, hb, closure_minimal ha isClosed_closure hx⟩

private def rows (p : V →+ (Fin k → ZMod 2)) (α : Index) (i : Fin k) : G q c :=
  ⟨fun β ↦ p (column q c β α) i, {α}, countable_singleton _,
    ((Pi.evalAddMonoidHom (fun _ ↦ ZMod 2) i).comp p).comp (Pi.evalAddMonoidHom (fun _ ↦ V) α),
    fun _ _ h ↦ congrArg (fun v ↦ p v i) (h (mem_singleton α)), fun _ ↦ rfl⟩

private theorem zero_mem (p : V →+ (Fin k → ZMod 2)) :
    (0 : Fin k → G q c) ∈ closure (range (rows q c p)) := by
  apply (closure_iff q c).mpr
  intro F
  obtain ⟨α, ha⟩ := gt_countable F.countable_toSet
  refine ⟨rows q c p α, mem_range_self α, ?_⟩
  intro β hb
  change p (column q c β α) = 0
  rw [column, ite_eq_right (ha β hb).not_gt, map_zero]

/-- As soon as the observations jointly separate all letters, the rows witness
the full tightness of the ambient power. -/
theorem power_large (p : V →+ (Fin k → ZMod 2)) (hp : Function.Injective p) :
    M < topTightness (Fin k → G q c) := by
  apply lt_of_not_ge
  intro h
  obtain ⟨B, hb, hB, hz⟩ := Sapirovskii.isTightnessLE_topTightness _ _ (zero_mem q c p)
  choose r hr using fun x : B ↦ (show ∃ α, rows q c p α = x.val from hb x.property)
  obtain ⟨β, hβ⟩ := gt_small (κ := L) (S := range r)
    (mk_range_le.trans_lt (hB.trans_lt (h.trans_lt (Order.lt_succ M))))
  obtain ⟨x, hxb, hx⟩ := (closure_iff q c).mp hz {β}
  let y : B := ⟨x, hxb⟩
  have he : bits q c x β = 0 := hx (Finset.mem_singleton_self β)
  rw [← show rows q c p (r y) = x from hr y] at he
  change p (column q c β (r y)) = 0 at he
  rw [column, ite_eq_left (hβ _ (mem_range_self y))] at he
  exact (q _).property (hp (he.trans (map_zero p).symm))

/-- Choose any countable nontrivial alphabet for the pattern theorem. -/
theorem exists_decode (V : Type) [AddCommGroup V] [Countable V] [Nontrivial V] :
    ∃ q : unitInterval → {v : V // v ≠ 0}, Function.Surjective q := by
  obtain ⟨v, hv⟩ := exists_ne (0 : V)
  have : Nonempty {v : V // v ≠ 0} := ⟨⟨v, hv⟩⟩
  obtain ⟨e⟩ : Nonempty ({v : V // v ≠ 0} ↪ unitInterval) :=
    (Cardinal.le_def _ _).mp (mk_le_aleph0.trans (aleph0_lt_continuum.le.trans_eq
      mk_unitInterval.symm))
  exact ⟨_, (Function.leftInverse_invFun e.injective).surjective⟩

/-- A shorter tuple of bits cannot distinguish all letters of an n-bit alphabet. -/
theorem bits_lt {n : ℕ} (h : k < n) : #(Fin k → ZMod 2) < #(Fin n → ZMod 2) := by
  simp only [Cardinal.mk_fintype, Fintype.card_fun, Fintype.card_fin, ZMod.card]
  exact_mod_cast Nat.pow_lt_pow_right (by decide : 1 < 2) h

end TopologyByExample.OpenProblems.Solutions.PatternGroups
