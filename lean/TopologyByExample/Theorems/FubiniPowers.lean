/-
Copyright (c) 2026 Stepan, Vadim. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Stepan, Vadim
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Order
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Data.Nat.Pairing

/-! # Fubini powers as subspaces of Cantor cubes

The original mathematical argument was developed with ChatGPT under the direction of
Vadim. The Lean formalisation was written by OpenAI Codex (GPT-6) under the
direction of Stepan. ChatGPT (GPT-6.2), under the direction of Vadim, adapted
the formalisation to this repository.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.FubiniPowers
/-- Indices of the Fubini square. -/
abbrev I := ℕ × ℕ
/-- Indices of the Fubini cube. -/
abbrev J := I × ℕ
/-- Enumerate the pairs. -/
abbrev e := Nat.pairEquiv
/-- Enumerate the triples. -/
abbrev d : J ≃ ℕ := (e.prodCongr (Equiv.refl ℕ)).trans e
/-- The Cantor subspace of characteristic functions of members of an ultrafilter. -/
abbrev Space {X : Type} (u : Ultrafilter X) :=
  {a : X → Bool // ∀ᶠ i in (u : Filter X), a i = true}

variable (u : Ultrafilter ℕ)
/-- The underlying filter on the natural numbers. -/
abbrev U := (u : Filter ℕ)
/-- The Fubini square of the ultrafilter. -/
def V := u.bind fun i => u.map (Prod.mk i)
/-- The Fubini cube of the ultrafilter. -/
def W := (V u).bind fun s => u.map (Prod.mk s)
/-- Membership in the square, expressed using iterated eventuality. -/
abbrev big (a : I → Bool) := ∀ᶠ i in U u, ∀ᶠ j in U u, a (i, j) = true
/-- Membership in the cube, expressed using iterated eventuality. -/
abbrev large (b : J → Bool) := ∀ᶠ s in (V u : Filter I), ∀ᶠ k in U u, b (s, k) = true

variable (free : U u ≤ atTop)
include free in
lemma tail (n : ℕ) : ∀ᶠ i in U u, n < i := free (eventually_gt_atTop n)

include free in
lemma vtail (n : ℕ) : ∀ᶠ s in (V u : Filter I), n < e s := by
  change ∀ᶠ i in U u, ∀ᶠ j in U u, n < Nat.pair i j
  exact Eventually.of_forall fun i => (tail u free n).mono fun j hj =>
    lt_of_lt_of_le hj (Nat.right_le_pair i j)

/-- Record increasing paths of length two and triples encoded by loops. -/
def F (a : I → Bool) (t : J) : Bool :=
  let (i, j) := t.1
  let k := t.2
  (decide (i < j ∧ j < k) && a (i, j) && a (j, k)) || a (d t, d t)

lemma bin {X : Type} [TopologicalSpace X] {f g : X → Bool}
    (op : Bool → Bool → Bool) (hf : Continuous f) (hg : Continuous g) :
    Continuous fun x => op (f x) (g x) :=
  (continuous_of_discreteTopology (f := Function.uncurry op)).comp (hf.prodMk hg)

lemma continuous_F : Continuous F := by
  apply continuous_pi
  rintro ⟨⟨i, j⟩, k⟩
  exact bin Bool.or (bin Bool.and (bin Bool.and continuous_const
    (continuous_apply (i, j))) (continuous_apply (j, k))) (continuous_apply _)

include free in
lemma F_mem {a : I → Bool} (ha : big u a) : large u (F a) := by
  change ∀ᶠ i in U u, ∀ᶠ j in U u, ∀ᶠ k in U u, F a ((i, j), k) = true
  filter_upwards [ha] with i hi
  filter_upwards [hi, ha, tail u free i] with j hij hj ij
  filter_upwards [hj, tail u free j] with k hjk jk
  simp [F, ij, jk, hij, hjk]

include free in
lemma F_onto (b : J → Bool) (hb : large u b) : ∃ a, big u a ∧ F a = b := by
  classical
  let good := fun i j => ∀ᶠ k in U u, b ((i, j), k) = true
  let edge := fun j k => j < k ∧ good j k ∧ ∀ i < j, good i j → b ((i, j), k) = true
  let a := fun p : I => decide (edge p.1 p.2) || (decide (p.1 = p.2) && b (d.symm p.1))
  refine ⟨a, ?_, ?_⟩
  · change ∀ᶠ j in U u, ∀ᶠ k in U u, good j k at hb
    filter_upwards [hb] with j hj
    have h : ∀ᶠ k in U u, ∀ i < j, good i j → b ((i, j), k) = true := by
      simp only [← Finset.mem_range, eventually_all_finset]
      intro i _
      by_cases hi : good i j
      · exact Eventually.mono hi fun k hk _ => hk
      · exact Eventually.of_forall fun _ h => (hi h).elim
    filter_upwards [hj, h, tail u free j] with k hk he hlt
    have hed : edge j k := ⟨hlt, hk, he⟩
    change (decide (edge j k) || (decide (j = k) && b (d.symm j))) = true
    simp only [hed, decide_true, Bool.true_or]
  · funext ⟨⟨i, j⟩, k⟩
    have diag (t : J) : a (d t, d t) = b t := by unfold a; rw [d.symm_apply_apply]; simp [edge]
    unfold F
    simp only [diag]
    by_cases h : i < j ∧ j < k
    · have he : a (i, j) = true → a (j, k) = true → b ((i, j), k) = true := by
        simp only [a, h.1.ne, h.2.ne, decide_false, Bool.false_and, Bool.or_false,
          decide_eq_true_eq]
        exact fun x y => y.2.2 i h.1 x.2.1
      revert he
      simp only [h]
      cases a (i, j) <;> cases a (j, k) <;> cases b ((i, j), k) <;> simp
    · simp [h]

/-- Detect a disagreement with the zeroth section in the first n coordinates. -/
def mismatch (b : J → Bool) : ℕ → Bool
  | 0 => false
  | n+1 => mismatch b n || (b (d.symm n) != b ((d.symm n).1, 0))

/-- Read the zeroth section and include all coordinates after a disagreement. -/
def R (b : J → Bool) (s : I) := b (s, 0) || mismatch b (e s)

lemma continuous_R : Continuous R := by
  have aux (n : ℕ) : Continuous fun b => mismatch b n := by
    induction n with
    | zero => exact continuous_const
    | succ n ih => exact bin Bool.or ih (bin (· != ·) (continuous_apply _) (continuous_apply _))
  exact continuous_pi fun s => bin Bool.or (continuous_apply _) (aux (e s))

lemma R_const (a : I → Bool) : R (fun t => a t.1) = a := by
  have aux (n : ℕ) : mismatch (fun t => a t.1) n = false := by
    induction n <;> simp_all [mismatch]
  funext s
  simp [R, aux]

include free in
lemma R_mem {b : J → Bool} (hb : large u b) : big u (R b) := by
  change ∀ᶠ s in (V u : Filter I), R b s = true
  by_cases h : ∀ t : J, b t = b (t.1, 0)
  · filter_upwards [hb] with s hs
    obtain ⟨k, hk⟩ := hs.exists
    rw [h (s, k)] at hk
    simp [R, hk]
  push Not at h
  obtain ⟨t, ht⟩ := h
  filter_upwards [vtail u free (d t)] with s hs
  have aux (n : ℕ) (hn : d t + 1 ≤ n) : mismatch b n = true := by
    induction n, hn using Nat.le_induction with
    | base => rw [mismatch, d.symm_apply_apply]; simp [ht]
    | succ n _ ih => simp [mismatch, ih]
  rw [R, aux _ hs, Bool.or_true]

-- Editing one fibre preserves membership, and pushing the edit out to infinity
-- gives convergence to the original point.
/-- Change a tail of one fibre without leaving the cube. -/
def edit (hf : U u ≤ atTop) (x : Space (W u)) (s : I) (v : Bool) (n : ℕ) : Space (W u) :=
  ⟨fun t => if t.1 = s ∧ n < t.2 then v else x.val t, by
    change large u (fun t => if t.1 = s ∧ n < t.2 then v else x.val t)
    have hx : large u x.val := x.property
    filter_upwards [hx, vtail u hf (e s)] with r hr h
    filter_upwards [hr] with k hk
    simp [show r ≠ s from fun eq => (ne_of_lt h) (congrArg e eq.symm), hk]⟩

include free in
/-- The cube does not embed into the square as a closed subspace. -/
theorem noEmbedding (f : Space (W u) → Space (V u)) (hf : IsClosedEmbedding f) : False := by
  let bit := fun (x : Space (W u)) (n : ℕ) => (f x).val (e.symm n)
  have step (n : ℕ) (x : Space (W u)) :
      ∃ y : Space (W u), (∀ i ≤ n, bit y i = bit x i) ∧
        (∀ s : I, e s ≠ n → ∀ k, y.val (s, k) = x.val (s, k)) ∧
        ∀ᶠ k in U u, y.val (e.symm n, k) = !(bit x n) := by
    let g := edit u free x (e.symm n) (!(bit x n))
    have hg : Tendsto g atTop (𝓝 x) := by
      apply tendsto_subtype_rng.mpr
      apply tendsto_pi_nhds.mpr
      intro t
      apply tendsto_nhds_of_eventually_eq
      filter_upwards [eventually_ge_atTop t.2] with k hk
      simp [g, edit, not_lt.mpr hk]
    have stable : ∀ᶠ m in atTop, ∀ i ∈ Finset.range (n+1), bit (g m) i = bit x i := by
      rw [eventually_all_finset]
      intro i _
      have hc : Continuous (fun z => bit z i) :=
        (continuous_apply _).comp (continuous_subtypeVal.comp hf.continuous)
      have ht := (hc.tendsto x).comp hg
      rw [nhds_discrete, tendsto_pure] at ht
      exact ht
    obtain ⟨m, hm⟩ := stable.exists
    refine ⟨g m, fun i hi => hm i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi)), ?_, ?_⟩
    · intro s hs k
      have hne : s ≠ e.symm n := fun h => hs (e.eq_symm_apply.mp h)
      change (if s = e.symm n ∧ m < k then !(bit x n) else x.val (s, k)) = x.val (s, k)
      exact ite_eq_right (fun h => hne h.1)
    · filter_upwards [tail u free m] with k hk
      simp [g, edit, hk]
  choose nextPoint spec using step
  let x : ℕ → Space (W u) := Nat.rec ⟨fun _ => true, Eventually.of_forall fun _ => rfl⟩ nextPoint
  let a := fun s : I => bit (x (e s)) (e s)
  let b := fun t : J => (x (e t.1 + 1)).val t
  have ha : Tendsto (fun m => (f (x m)).val) atTop (𝓝 a) := by
    apply tendsto_pi_nhds.mpr
    intro s
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_ge_atTop (e s)] with m hm
    induction m, hm using Nat.le_induction with
    | base => simp only [a, bit, Equiv.symm_apply_apply]
    | succ m hm ih =>
      have h := (spec m (x m)).1 (e s) hm
      unfold bit at h
      rw [e.symm_apply_apply] at h
      exact h.trans ih
  have hb : Tendsto (fun m => (x m).val) atTop (𝓝 b) := by
    apply tendsto_pi_nhds.mpr
    rintro ⟨s, k⟩
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_ge_atTop (e s + 1)] with m hm
    induction m, hm using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact ((spec m (x m)).2.1 s (ne_of_lt hm) k).trans ih
  have flip : large u b ↔ ¬big u a := by
    have eq : {s : I | ∀ᶠ k in U u, b (s, k) = true} = {s : I | a s = true}ᶜ := by
      ext s
      change (∀ᶠ k in U u, b (s, k) = true) ↔ a s ≠ true
      have h := (spec (e s) (x (e s))).2.2
      rw [e.symm_apply_apply] at h
      change ∀ᶠ k in U u, b (s, k) = !(a s) at h
      constructor
      · intro p he
        obtain ⟨k, hk, hk'⟩ := (p.and h).exists
        simp [hk, he] at hk'
      · intro p
        exact h.mono fun k hk => by simp [hk, p]
    change {s : I | ∀ᶠ k in U u, b (s, k) = true} ∈ V u ↔ {s : I | a s = true} ∉ V u
    rw [eq, Ultrafilter.compl_mem_iff_notMem]
  have out : ¬large u b := by
    intro h
    have ht : Tendsto x atTop (𝓝 (⟨b, h⟩ : Space (W u))) := tendsto_subtype_rng.mpr hb
    have he := tendsto_nhds_unique ha (tendsto_subtype_rng.mp ((hf.continuous.tendsto _).comp ht))
    exact flip.mp h (he.symm ▸ (f ⟨b, h⟩).property : big u a)
  let z : Space (V u) := ⟨a, not_not.mp (mt flip.mpr out)⟩
  have hz : Tendsto (f ∘ x) atTop (𝓝 z) := tendsto_subtype_rng.mpr ha
  obtain ⟨y, hy⟩ := hf.isClosed_range.mem_of_tendsto hz
    (Eventually.of_forall fun m => ⟨x m, rfl⟩)
  rw [← hy] at hz
  have he := tendsto_nhds_unique hb (tendsto_subtype_rng.mp (hf.tendsto_nhds_iff.mpr hz))
  exact out (he.symm ▸ y.property : large u b)

/-- Each space is a continuous image of the other, yet they are not homeomorphic. -/
def Mutual {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] :=
  (∃ f : X → Y, Continuous f ∧ Function.Surjective f) ∧
  (∃ g : Y → X, Continuous g ∧ Function.Surjective g) ∧
  IsEmpty (X ≃ₜ Y)

include free in
/-- The Fubini square and cube are mutual continuous images but not homeomorphic. -/
theorem fubini : Mutual (X := Space (V u)) (Y := Space (W u)) := by
  refine ⟨⟨fun x => ⟨F x.val, F_mem u free x.property⟩,
    (continuous_F.comp continuous_subtypeVal).subtype_mk _, ?_⟩,
    ⟨fun y => ⟨R y.val, R_mem u free y.property⟩,
    (continuous_R.comp continuous_subtypeVal).subtype_mk _, ?_⟩, ⟨fun h =>
    noEmbedding u free h.symm h.symm.isClosedEmbedding⟩⟩
  · intro y
    obtain ⟨a, ha, he⟩ := F_onto u free y.val y.property
    exact ⟨⟨a, ha⟩, Subtype.ext he⟩
  · intro x
    have hx : ∀ᶠ s in (V u : Filter I), x.val s = true := x.property
    have h : large u (fun t => x.val t.1) :=
      hx.mono fun _ hs => Eventually.of_forall fun _ => hs
    exact ⟨⟨fun t => x.val t.1, h⟩, Subtype.ext (R_const x.val)⟩

-- Renaming coordinates preserves the subspace topology.
/-- A bijective change of coordinates induces a homeomorphism on the subspaces. -/
def rename {X : Type} (p : Ultrafilter X) (r : X ≃ ℕ) :
    Space p ≃ₜ Space (p.map r) where
  toFun x := ⟨fun n => x.val (r.symm n), by
    change ∀ᶠ i in (p : Filter X), x.val (r.symm (r i)) = true
    simp only [Equiv.symm_apply_apply]
    exact x.property⟩
  invFun y := ⟨fun i => y.val (r i), y.property⟩
  left_inv x := Subtype.ext (funext fun i => congrArg x.val (r.symm_apply_apply i))
  right_inv y := Subtype.ext (funext fun i => congrArg y.val (r.apply_symm_apply i))
  continuous_toFun := (continuous_pi fun i =>
    (continuous_apply (r.symm i)).comp (continuous_subtypeVal
      (p := fun a : X → Bool => ∀ᶠ i in (p : Filter X), a i = true))).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    exact (continuous_apply (r i)).comp (continuous_subtypeVal
      (p := fun a : ℕ → Bool => ∀ᶠ j in (p.map r : Filter ℕ), a j = true))

lemma transport {X Y X' Y' : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace X'] [TopologicalSpace Y'] (p : X ≃ₜ X') (q : Y ≃ₜ Y')
    (h : Mutual (X := X) (Y := Y)) : Mutual (X := X') (Y := Y') := by
  obtain ⟨⟨f, hf, sf⟩, ⟨g, hg, sg⟩, hn⟩ := h
  exact ⟨⟨q ∘ f ∘ p.symm, q.continuous.comp (hf.comp p.symm.continuous),
      q.surjective.comp (sf.comp p.symm.surjective)⟩,
    ⟨p ∘ g ∘ q.symm, p.continuous.comp (hg.comp q.symm.continuous),
      p.surjective.comp (sg.comp q.symm.surjective)⟩,
    ⟨fun t => hn.false ((p.trans t).trans q.symm)⟩⟩

/-- Two free ultrafilters on the naturals witnessing the failure of the implication. -/
theorem counterexample : ∃ v w : Ultrafilter ℕ, U v ≤ cofinite ∧ U w ≤ cofinite ∧
    Mutual (X := Space v) (Y := Space w) := by
  let p := hyperfilter ℕ
  have hp : U p ≤ atTop := Nat.cofinite_eq_atTop ▸ (hyperfilter_le_cofinite (α := ℕ))
  refine ⟨(V p).map e, (W p).map d, ?_, ?_,
    transport (rename (V p) e) (rename (W p) d) (fubini p hp)⟩
  · rw [Nat.cofinite_eq_atTop]
    exact tendsto_atTop.2 fun n => (vtail p hp n).mono fun _ h => h.le
  · rw [Nat.cofinite_eq_atTop]
    suffices Tendsto d (W p : Filter J) atTop from this
    apply tendsto_atTop.2
    intro n
    change ∀ᶠ s in (V p : Filter I), ∀ᶠ k in U p, n ≤ Nat.pair (e s) k
    exact Eventually.of_forall fun s => (tail p hp n).mono fun k hk =>
      hk.le.trans (Nat.right_le_pair _ _)

end TopologyByExample.FubiniPowers
