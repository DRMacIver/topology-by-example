/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# Triangle bounds against all ultrafilters

The first step uses the cofinality of the ultrapower of the natural numbers, as in
Alan Dow's *Two results on special points*, §2. A coloring of pairs in a successor cardinal
and one extra vertex for each possible assignment of bounds to the pairs give thresholds
which cannot be met by any system of bounds on edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0382

open Cardinal Filter Function Order Set

/-- A map from a regular well-order to a smaller set has a cofinal fiber. -/
private theorem cofinal_fiber {A I : Type} [LinearOrder A] (h : #I < cof A) (f : A → I) :
    ∃ i, IsCofinal {a | f a = i} := by
  by_contra! hn
  choose b hb using fun i => not_isCofinal_iff.mp (hn i)
  apply h.not_ge
  refine le_trans (cof_le (s := range b) ?_) mk_range_le
  exact fun a => ⟨b (f a), mem_range_self _, (hb (f a) a rfl).le⟩

/-- Color each ordered pair by a member of the given linear order. For any labeling
of vertices, some pair has a color bounding both vertex labels. -/
private theorem pair_bounds (L : Type) [LinearOrder L] [Nonempty L] [NoMaxOrder L] :
    ∃ (A : Type) (g : A → A → L), ∀ d : A → L, ∃ a b, d a ≤ g a b ∧ d b ≤ g a b := by
  classical
  let κ := cof L
  let I := κ.ord.ToType
  let A := (succ κ).ord.ToType
  have hκ : ℵ₀ ≤ κ := aleph0_le_cof
  have hI : #I = κ := mk_ord_toType _
  have hA : #A = succ κ := mk_ord_toType _
  have hreg : cof A = succ κ := (Ordinal.cof_toType _).trans (isRegular_succ hκ).cof_ord
  obtain ⟨S, hS, hcard⟩ := exists_cof_eq L
  obtain ⟨e⟩ := Cardinal.eq.mp (hI.trans hcard.symm)
  let s : I → L := fun i => e i
  have hsmall (i : I) : #(Iic i) < κ :=
    (mk_Iic_lt i (by rw [hI, Ordinal.type_toType]) (hI.symm ▸ hκ)).trans_eq hI
  have hbound (i : I) : ¬ IsCofinal (s '' Iic i) :=
    fun h => (hsmall i).not_ge ((cof_le h).trans mk_image_le)
  choose t ht using fun i => not_isCofinal_iff.mp (hbound i)
  have hemb (b : A) : Nonempty (Iio b ↪ I) := by
    apply (le_def _ _).mp
    rw [hI, ← lt_succ_iff]
    exact (mk_Iio_lt b (by rw [hA, Ordinal.type_toType])).trans_eq hA
  let j (b : A) := (hemb b).some
  let g : A → A → L := fun a b => if h : a < b then t (j b ⟨a, h⟩) else Classical.arbitrary L
  refine ⟨A, g, ?_⟩
  intro d
  have hlabel (a : A) : ∃ i, d a ≤ s i := by
    obtain ⟨y, hy, hdy⟩ := hS (d a)
    obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
    exact ⟨i, by simpa only [s, hi] using hdy⟩
  choose f hf using hlabel
  obtain ⟨i, hi⟩ := cofinal_fiber (by rw [hI, hreg]; exact lt_succ κ) f
  let H := {a | f a = i}
  have hcof : #I < cof H := by rw [cof_eq_of_isCofinal hi, hreg, hI]; exact lt_succ κ
  obtain ⟨u⟩ := (le_def I H).mp (hcof.le.trans (cof_le_cardinalMk H))
  obtain ⟨b, hb⟩ := (not_isCofinal_iff (s := range u)).mp
    (fun h => hcof.not_ge ((cof_le h).trans mk_range_le))
  let v : I → Iio b.val := fun r => ⟨(u r).val, hb (u r) (mem_range_self r)⟩
  have hv : Injective v :=
    fun _ _ h => u.injective (Subtype.ext (congrArg (fun z : Iio b.val => z.val) h))
  have hhigh : ∃ r, i ≤ j b.val (v r) := by
    by_contra! hl
    let w : I → Iic i := fun r => ⟨j b.val (v r), (hl r).le⟩
    have hw : Injective w := fun _ _ h =>
      hv ((j b.val).injective (congrArg Subtype.val h))
    exact (hsmall i).not_ge (hI.ge.trans (mk_le_of_injective hw))
  obtain ⟨r, hr⟩ := hhigh
  have hx : s i ≤ g (u r).val b.val := by
    rw [show g (u r).val b.val = t (j b.val (v r)) from dite_eq_left (v r).property]
    exact (ht _ _ (mem_image_of_mem s hr)).le
  have hconst (a : H) : d a.val ≤ s i :=
    (hf a.val).trans_eq (congrArg s a.property)
  exact ⟨_, _, (hconst (u r)).trans hx, (hconst b).trans hx⟩

private theorem ultrapower_pairs (U : Ultrafilter ℕ) :
    ∃ (A : Type) (g : A → A → ℕ → ℕ), ∀ d : A → ℕ → ℕ, ∃ a b,
      ∀ᶠ n in (U : Filter ℕ), d a n ≤ g a b n ∧ d b n ≤ g a b n := by
  classical
  let L := Germ (U : Filter ℕ) ℕ
  let : LinearOrder L :=
    { (inferInstance : PartialOrder L) with
      le_total := fun x y => Germ.inductionOn₂ x y fun f g =>
        Ultrafilter.eventually_or.mp (Eventually.of_forall fun n => le_total (f n) (g n))
      toDecidableLE := Classical.decRel _
      min := fun a b => if a ≤ b then a else b
      max := fun a b => if a ≤ b then b else a }
  let : NoMaxOrder L := by
    constructor
    intro x
    induction x using Germ.inductionOn with
    | h f =>
      refine ⟨↑(fun n => f n + 1), lt_of_not_ge ?_⟩
      intro h
      obtain ⟨n, hn⟩ := (Germ.coe_le.mp h).exists
      exact (Nat.lt_succ_self (f n)).not_ge hn
  obtain ⟨A, g, hg⟩ := pair_bounds L
  have hrep (x : L) : ∃ f : ℕ → ℕ, (f : L) = x :=
    Germ.inductionOn x fun f => ⟨f, rfl⟩
  choose r hr using hrep
  refine ⟨A, fun a b => r (g a b), fun d => ?_⟩
  obtain ⟨a, b, ha, hb⟩ := hg (fun a => ↑(d a))
  rw [← hr (g a b)] at ha hb
  exact ⟨a, b, (Germ.coe_le.mp ha).and (Germ.coe_le.mp hb)⟩

/-- In one set of vertices prescribe thresholds on triples at all levels. For any
ultrafilter on levels, even a principal one, and any candidate bounds on edges, there
is a triple on which the three bounds are simultaneously too small on a large set. -/
theorem triangle_bounds :
    ∃ (V : Type) (c : V → V → V → ℕ → ℕ),
      ∀ (U : Ultrafilter ℕ) (f : V → V → ℕ → ℕ), ∃ a b d,
        ∀ᶠ n in (U : Filter ℕ), f a b n < c a b d n ∧ f a d n < c a b d n ∧
          f b d n < c a b d n := by
  classical
  choose A g hg using ultrapower_pairs
  let B := Σ U, A U
  let F := B → B → ℕ → ℕ
  let V := B ⊕ (F × F)
  let c : V → V → V → ℕ → ℕ
    | .inl a, .inl b, .inr (r, h), n => max (r a b n) (h a b n) + 1
    | _, _, _, _ => 0
  refine ⟨V, c, fun U f => ?_⟩
  let ι : A U → B := Sigma.mk U
  have hinj : Injective ι := by
    intro a b h
    exact eq_of_heq ((Sigma.mk.inj h).2)
  have : Nonempty (A U) := (hg U (fun _ _ => 0)).nonempty
  let r : F := fun a b => g U (invFun ι a) (invFun ι b)
  let h : F := fun a b => f (.inl a) (.inl b)
  let d : V := .inr (r, h)
  obtain ⟨a, b, hab⟩ := hg U (fun a => f (.inl (ι a)) d)
  refine ⟨.inl (ι a), .inl (ι b), d, ?_⟩
  filter_upwards [hab] with n hn
  have hr : r (ι a) (ι b) n = g U a b n := by
    simp only [r, leftInverse_invFun hinj _]
  have heq : c (.inl (ι a)) (.inl (ι b)) d n = max (g U a b n) (h (ι a) (ι b) n) + 1 :=
    by rw [← hr]
  rw [heq]
  exact ⟨Nat.lt_succ_of_le (le_max_right _ _),
    Nat.lt_succ_of_le (hn.1.trans (le_max_left _ _)),
    Nat.lt_succ_of_le (hn.2.trans (le_max_left _ _))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0382
