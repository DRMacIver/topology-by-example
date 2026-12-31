/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.Prod.Lex.Basic
import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Two filters and finite supports

Put a uniform ultrafilter on the countable ordinals. A second well-ordered set
consists of small sets for this ultrafilter, repeated along the second uncountable
ordinal. Its filter requires arbitrarily high levels and the inclusion of any
prescribed finite set.

For any ordering of the first set, finite demands on a cofinal subset can be
met simultaneously by one small set. This will rule out a shared direction of
convergence in a coarser linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TournamentFilter

/-- The first arm. -/
abbrev Y := OmegaOne

/-- A uniform ultrafilter, considered as a filter. -/
def U : Filter Y := ↑(Ultrafilter.of (atTop : Filter Y))

instance : U.NeBot := by unfold U; infer_instance

theorem tail (y : Y) : ∀ᶠ z in U, y < z :=
  (eventually_gt_atTop y).filter_mono (Ultrafilter.of_le _)

theorem avoid {A : Set Y} (h : A.Countable) : Aᶜ ∈ U := by
  obtain ⟨y, hy⟩ := OmegaOne.bddAbove_of_countable h
  filter_upwards [tail y] with z hz ha
  exact hz.not_ge (hy ha)

private theorem size : #Y = ℵ₁ := by
  unfold Y OmegaOne
  rw [mk_toType, Ordinal.card_omega]

/-- An unbounded subfamily of finite sets has small union. -/
private theorem thin (f : Y → Finset Y) :
    ∃ A : Set Y, Aᶜ ∈ U ∧ ∀ y : Y, ∃ z ≥ y, (f z : Set Y) ⊆ A := by
  have hu : ℵ₁ ≤ #(↥(univ : Set Y)) := by rw [mk_univ, size]
  obtain ⟨T, -, ht, R, -, hd⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hu f
  obtain ⟨e⟩ : Nonempty (Y × Y ↪ T) := by
    apply (Cardinal.le_def _ _).mp
    simpa only [mk_prod, lift_id, size, mul_eq_self aleph0_lt_aleph_one.le] using ht
  let P (i : Y) := ⋃ j : Y, (↑(f (e (i, j)).val) : Set Y)
  have good : ∃ i, (P i)ᶜ ∈ U := by
    obtain ⟨i, j, hij⟩ := exists_pair_ne Y
    by_contra! h
    have large (k : Y) : P k ∈ U :=
      ((Ultrafilter.of (atTop : Filter Y)).mem_or_compl_mem (P k)).resolve_right (h k)
    obtain ⟨x, ⟨hx, hx'⟩, hr⟩ :=
      Filter.nonempty_of_mem (inter_mem (inter_mem (large i) (large j))
        (avoid R.finite_toSet.countable))
    obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    obtain ⟨b, hb⟩ := mem_iUnion.mp hx'
    exact Finset.disjoint_left.mp (hd (e (i, a)).property (e (j, b)).property
      (fun he ↦ hij (congrArg Prod.fst (e.injective (Subtype.ext he)))))
        (Finset.mem_sdiff.mpr ⟨ha, hr⟩) (Finset.mem_sdiff.mpr ⟨hb, hr⟩)
  obtain ⟨i, hi⟩ := good
  refine ⟨P i, hi, fun y ↦ ?_⟩
  have bound : ∃ j, y ≤ (e (i, j)).val := by
    by_contra! h
    let g : Y → Y := fun j ↦ (e (i, j)).val
    have hg : Function.Injective g := fun a b h ↦
      congrArg Prod.snd (e.injective (show e (i, a) = e (i, b) from Subtype.ext h))
    exact not_countable_univ ((OmegaOne.countable_Iic y).preimage
      (f := g) hg |>.mono fun j _ ↦ (h j).le)
  obtain ⟨j, hj⟩ := bound
  exact ⟨_, hj, subset_iUnion (fun k ↦ (↑(f (e (i, k)).val) : Set Y)) j⟩

/-- A single small set meets the demands at cofinally many members of an ordered family. -/
theorem cofinal_support {L : Type} [LinearOrder L] (a : Y → L) (D : Set Y)
    (f : Y → Finset Y) :
    ∃ A : Set Y, Aᶜ ∈ U ∧ ∀ y ∈ D, ∃ z ∈ D, a y ≤ a z ∧ (f z : Set Y) ⊆ A := by
  by_cases h : ∃ C : Set Y, C.Countable ∧ ∀ y ∈ D, ∃ z ∈ D, z ∈ C ∧ a y ≤ a z
  · obtain ⟨C, hc, h⟩ := h
    refine ⟨⋃ z ∈ C, (f z : Set Y), avoid (hc.biUnion fun z _ ↦
      (f z).finite_toSet.countable), fun y hy ↦ ?_⟩
    obtain ⟨z, hz, hzc, he⟩ := h y hy
    exact ⟨z, hz, he, fun x hx ↦ mem_iUnion₂.mpr ⟨z, hzc, hx⟩⟩
  push Not at h
  choose g hg hdom using fun i ↦ h _ (OmegaOne.countable_Iic i)
  obtain ⟨A, ha, hA⟩ := thin (f ∘ g)
  refine ⟨A, ha, fun y hy ↦ ?_⟩
  obtain ⟨i, hi, hfi⟩ := hA y
  exact ⟨g i, hg i, (hdom i y hy hi).le, hfi⟩

/-- Levels on the second arm. -/
abbrev Level := (Order.succ #Y).ord.ToType

theorem bound {ι : Type} (hι : #ι ≤ #Y) (f : ι → Level) :
    ∃ b, ∀ i, f i < b := by
  by_contra! h
  have hc : IsCofinal (range f) := by
    intro x
    obtain ⟨i, hi⟩ := h x
    exact ⟨_, mem_range_self i, hi⟩
  have hlt := ((Order.cof_le hc).trans mk_range_le).trans hι
  rw [Ordinal.cof_toType, (Cardinal.isRegular_succ (aleph0_le_mk Y)).cof_ord] at hlt
  exact (Order.lt_succ _).not_ge hlt

/-- The possible labels at each level. -/
abbrev Label := {A : Set Y // Aᶜ ∈ U}

/-- Repeat a well-order of the small sets at each level. -/
abbrev B := Level ×ₗ (#Label).ord.ToType

/-- A well-ordering of the small subsets. -/
def encodeLabel : (#Label).ord.ToType ≃ Label :=
  Classical.choice (Cardinal.eq.mp (mk_ord_toType _))

/-- The level of a point on the second arm. -/
def level (b : B) : Level := (ofLex b).1

/-- Its small set of labels. -/
def labels (b : B) : Set Y := (encodeLabel (ofLex b).2).val

theorem small (b : B) : (labels b)ᶜ ∈ U := (encodeLabel (ofLex b).2).property

theorem realize {A : Set Y} (ha : Aᶜ ∈ U) (l : Level) :
    ∃ b : B, l < level b ∧ labels b = A := by
  have : NoMaxOrder Level := Cardinal.noMaxOrder
    ((aleph0_le_mk Y).trans (Order.le_succ _))
  obtain ⟨m, hm⟩ := exists_gt l
  refine ⟨toLex (m, encodeLabel.symm ⟨A, ha⟩), hm, ?_⟩
  simp [labels]

/-- High levels with a prescribed finite set of labels. -/
def V : Filter B where
  sets := {A | ∃ l : Level, ∃ F : Finset Y,
    ∀ b, l < level b → (F : Set Y) ⊆ labels b → b ∈ A}
  univ_sets := by
    obtain ⟨l, -⟩ := bound (ι := Empty) (by simp) Empty.elim
    exact ⟨l, ∅, fun _ _ _ ↦ trivial⟩
  sets_of_superset := by
    rintro A D ⟨l, F, h⟩ hAD
    exact ⟨l, F, fun b hb hf ↦ hAD (h b hb hf)⟩
  inter_sets := by
    rintro A D ⟨l, F, h⟩ ⟨m, G, g⟩
    refine ⟨max l m, F ∪ G, fun b hb hf ↦ ?_⟩
    rw [Finset.coe_union, union_subset_iff] at hf
    exact ⟨h b (max_lt_iff.mp hb).1 hf.1, g b (max_lt_iff.mp hb).2 hf.2⟩

instance : V.NeBot := by
  constructor
  intro h
  obtain ⟨l, F, hf⟩ := show (∅ : Set B) ∈ V from h.symm ▸ mem_bot
  obtain ⟨b, hb, he⟩ := realize (avoid F.finite_toSet.countable) l
  exact hf b hb he.ge

theorem higher (l : Level) : ∀ᶠ b in V, l < level b :=
  ⟨l, ∅, fun _ hb _ ↦ hb⟩

theorem above (b : B) : ∀ᶠ c in V, b < c :=
  (higher (level b)).mono fun _ h ↦ Prod.Lex.lt_iff.mpr (Or.inl h)

theorem includes (y : Y) : ∀ᶠ b in V, y ∈ labels b := by
  obtain ⟨l, -⟩ := bound (ι := Empty) (by simp) Empty.elim
  exact ⟨l, {y}, fun b _ hb ↦ hb (by simp)⟩

/-- In a linear order the arms cannot converge to the same point from below. -/
theorem incompatible {L : Type} [LinearOrder L] (a : Y → L) (c : B → L) (p : L)
    (ha : ∀ᶠ y in U, a y < p) (hc : ∀ᶠ b in V, c b < p)
    (ha' : ∀ x < p, ∀ᶠ y in U, x < a y)
    (hc' : ∀ x < p, ∀ᶠ b in V, x < c b) : False := by
  obtain ⟨l, F, hF⟩ := hc
  have demand (y : Y) : ∃ m : Level, ∃ G : Finset Y,
      ∀ b, m < level b → (G : Set Y) ⊆ labels b → a y < p → a y < c b := by
    by_cases h : a y < p
    · obtain ⟨m, G, hg⟩ := hc' _ h
      exact ⟨m, G, fun b hb hg' _ ↦ hg b hb hg'⟩
    exact ⟨l, ∅, fun _ _ _ hy ↦ (h hy).elim⟩
  choose m G hg using demand
  obtain ⟨r, hr⟩ := bound le_rfl m
  obtain ⟨A, hA, hcof⟩ := cofinal_support a {y | a y < p} G
  have hu : (A ∪ (F : Set Y))ᶜ ∈ U := by
    rw [compl_union]
    exact inter_mem hA (avoid F.finite_toSet.countable)
  obtain ⟨b, hb, he⟩ := realize hu (max l r)
  obtain ⟨hl, hr'⟩ := max_lt_iff.mp hb
  have hbp : c b < p := hF b hl (he.symm ▸ subset_union_right)
  obtain ⟨y, hy, hby⟩ := (ha.and (ha' _ hbp)).exists
  obtain ⟨z, hz, hyz, hgz⟩ := hcof y hy
  exact (hby.trans_le hyz).not_ge (hg z b ((hr z).trans hr')
    (hgz.trans (he.symm ▸ subset_union_left)) hz).le

end TopologyByExample.OpenProblems.Resolved.TournamentFilter
