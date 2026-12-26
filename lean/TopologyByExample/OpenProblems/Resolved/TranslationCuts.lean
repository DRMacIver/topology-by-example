/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Filter.Cofinite
import Mathlib.Basic.Countable.Basic
import Mathlib.Logic.Equiv.List
import Mathlib.Tactic.Choose
import TopologyByExample.Theorems.Consolidated.GeneralLayer033

/-!
# A translation-invariant system of ranked cuts on the integers

We adapt the construction of FilterCuts.exists_cuts for TBE-OP-0622, described
in TBE-J-00054. The independent functions are supplied by Lucas Wiman's solution
of TBE-OP-0375. The cut method follows G. Gruenhage,
*Spaces in which the nondegenerate connected sets are the cofinite sets*,
Proc. Amer. Math. Soc. 122 (1994), Lemma 1.1.

Use the three vertices and two edges of a path in place of two vertices and
one edge, so that the extreme vertices have disjoint closures. Arrange
independence of all translates of all coordinates together.
Maximize a filter F preserving that independence. We use the sets whose
every translate belongs to F, and take every translate of each cut. To omit a
single cut one works in the coordinates of that cut. The other sides can be
prescribed there by independence, so no invariant maximality is needed.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Cardinal Function

namespace TopologyByExample.FilterCuts.Translation

open OpenProblems.Solutions.TbeOp0375

/-- A two-sided sequence containing every finite pattern outside every finite set. -/
private theorem coding :
    ∃ c : ℤ → ℕ, ∀ (t : Finset ℤ) (f : ℤ → ℕ) (s : Set ℤ), s.Finite →
      ∃ x ∉ s, ∀ g ∈ t, c (x + g) = f g := by
  classical
  let P := (Σ t : Finset ℤ, ↥t → ℕ) × Finset ℤ
  let : Nonempty P := ⟨⟨⟨∅, fun _ ↦ 0⟩, ∅⟩⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat P
  let t (n : ℕ) := (a n).1.1
  have step (n : ℕ) (u : ∀ m : ℕ, m < n → ℤ) :
      ∃ x ∉ (a n).2, ∀ (m : ℕ) (hm : m < n) (g : t n) (h : t m),
        x + g.val ≠ u m hm + h.val := by
    let d (m : Fin n) := range fun h : t m.val ↦ u m.val m.isLt + h.val
    have hd (m : Fin n) : (d m).Finite := finite_range _
    have bad (g : t n) : ((fun x ↦ x + g.val) ⁻¹' ⋃ m, d m).Finite :=
      (finite_iUnion hd).preimage (fun _ _ _ _ e ↦ add_right_cancel e)
    obtain ⟨x, hx⟩ := ((a n).2.finite_toSet.union (finite_iUnion bad)).exists_notMem
    refine ⟨x, fun h ↦ hx (.inl h), fun m hm g h e ↦ ?_⟩
    exact hx (.inr (mem_iUnion.mpr ⟨g, mem_iUnion.mpr ⟨⟨m, hm⟩, h, e.symm⟩⟩))
  choose pick hp using step
  let p := WellFoundedLT.fix (motive := fun _ ↦ ℤ) pick
  have h (n : ℕ) : p n ∉ (a n).2 ∧ ∀ m < n, ∀ (g : t n) (j : t m),
      p n + g.val ≠ p m + j.val := by
    rw [show p n = pick n (fun m _ ↦ p m) from WellFoundedLT.fix_eq _ n]
    exact hp n (fun m _ ↦ p m)
  let z (i : Σ n, ↥(t n)) := p i.1 + i.2.val
  have hz : Function.Injective z := by
    rintro ⟨n, g⟩ ⟨m, j⟩ e
    rcases lt_trichotomy n m with l | rfl | l
    · exact ((h m).2 n l j g e.symm).elim
    · exact congrArg (Sigma.mk n) (Subtype.ext (add_left_cancel e))
    · exact ((h n).2 m l g j e).elim
  let w (i : Σ n, ↥(t n)) := (a i.1).1.2 i.2
  let c := Function.extend z w (fun _ ↦ 0)
  have realizes (q : P) : ∃ x ∉ q.2, ∀ g : q.1.1, c (x + g.val) = q.1.2 g := by
    obtain ⟨n, rfl⟩ := ha q
    exact ⟨p n, (h n).1, fun g ↦ hz.extend_apply w (fun _ ↦ 0) ⟨n, g⟩⟩
  refine ⟨c, fun u f s hs ↦ ?_⟩
  obtain ⟨x, hx, he⟩ := realizes ⟨⟨u, fun g ↦ f g.val⟩, hs.toFinset⟩
  exact ⟨x, fun hh ↦ hx (hs.mem_toFinset.mpr hh), fun g hg ↦ he ⟨g, hg⟩⟩

private abbrev Request := Set ℤ × ℤ × ℤ
private abbrev Name := ℕ × Request
private abbrev Index := Name × ℤ
private abbrev Vertex := Option Bool
private abbrev Label := Vertex ⊕ Bool
private abbrev Family := Name → ℤ → Label

private def shifts (h : Family) (i : Index) (x : ℤ) := h i.1 (x + i.2)

private abbrev Admissible (h : Family) (F : Filter ℤ) := Ind (shifts h) id F univ

private theorem independent : ∃ h : Family, Admissible h cofinite := by
  classical
  have hcard : #Name = #(Set ℕ) := by
    simp only [Name, Request, mk_prod, lift_id, mk_set, mk_nat, mk_int, aleph0_mul_aleph0,
      two_power_aleph0, continuum_mul_aleph0, aleph0_mul_continuum]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard.le
  obtain ⟨g, hg⟩ := exists_funIndependent (M := ℕ) (V := Label)
    (by rw [mk_nat]; exact mk_le_aleph0)
  obtain ⟨c, hc⟩ := coding
  refine ⟨fun i z ↦ g (e i) (c z), fun E _ v S hs ↦ ?_⟩
  choose f hf using fun a : ℤ ↦ hg (E.image (e ∘ Prod.fst)) (fun j ↦ v (invFun e j, a))
  obtain ⟨x, hx, hp⟩ := hc (E.image Prod.snd) f Sᶜ hs
  refine ⟨x, not_not.mp hx, fun i hi ↦ ?_⟩
  change g (e i.1) (c (x + i.2)) = v i
  rw [hp i.2 (Finset.mem_image_of_mem _ hi)]
  simpa only [leftInverse_invFun e.injective i.1] using
    hf i.2 (e i.1) (Finset.mem_image_of_mem (e ∘ Prod.fst) hi)

private theorem maximal {h : Family} (hh : Admissible h cofinite) :
    ∃ F : Filter ℤ, F ≤ cofinite ∧ Minimal (Admissible h) F := by
  obtain ⟨F, hF, hm⟩ := zorn_ge_nonempty₀ {G : Filter ℤ | Admissible h G} (by
    intro C hC hc G hG
    have : Nonempty C := ⟨⟨G, hG⟩⟩
    refine ⟨⨅ i : C, i.val, Ind.iInf (fun i ↦ hC i.property) hc.directedOn.directed_val,
      fun H hH ↦ iInf_le _ (⟨H, hH⟩ : C)⟩) _ hh
  exact ⟨F, hF, hm⟩

private structure Block (h : Family) (F : Filter ℤ) (A : Set ℤ) where
  support : Finset Index
  value : Index → Label
  large : Set ℤ
  mem : large ∈ F
  avoid : ∀ z ∈ large, z ∈ pattern (shifts h) id support value → z ∉ A

private theorem has_block {h : Family} {F : Filter ℤ} (hm : Minimal (Admissible h) F)
    (A : Set ℤ) (hA : A ∉ F) : Nonempty (Block h F A) := by
  have hf : ¬Ind (shifts h) id (F ⊓ 𝓟 A) univ := fun he ↦
    hA (hm.2 he inf_le_left (mem_inf_of_right (mem_principal_self A)))
  simp only [Ind, not_forall] at hf
  obtain ⟨E, -, v, U, hU, hmiss⟩ := hf
  rw [mem_inf_principal] at hU
  exact ⟨⟨E, v, _, hU, fun z hz hp ha ↦ hmiss ⟨z, hz ha, hp⟩⟩⟩

private structure Data where
  h : Family
  F : Filter ℤ
  free : F ≤ cofinite
  ind : Admissible h F
  block : ∀ A ∉ F, Block h F A

private theorem has_data : Nonempty Data := by
  obtain ⟨h, hh⟩ := independent
  obtain ⟨F, hf, hm⟩ := maximal hh
  exact ⟨⟨h, F, hf, hm.1, fun A hA ↦ Classical.choice (has_block hm A hA)⟩⟩

namespace Data

variable (d : Data)

private abbrev Seed := {t : Request // t.1 ∉ d.F ∧ t.2.1 ≠ t.2.2}

private abbrev Cut := d.Seed × ℤ

private def witness (i : d.Cut) := d.block i.1.val.1 i.1.property.1

private def rank (j : Index) := j.1.1

private def level (i : d.Cut) := (d.witness i).support.sup rank + 1

private def name (i : d.Cut) : Name := (d.level i, i.1.val)

/-- Express the coordinates of the translated cuts in the frame of shift a. -/
private def key (a : ℤ) (i : d.Cut) : Index := (d.name i, i.2 - a)

private theorem key_injective (a : ℤ) : Injective (d.key a) := by
  intro i j e
  refine Prod.ext (Subtype.ext (congrArg (fun t : Index ↦ t.1.2) e)) ?_
  have he : i.2 - a = j.2 - a := congrArg Prod.snd e
  omega

private theorem fresh (a : ℤ) {i t : d.Cut} (ht : d.level i ≤ d.level t) :
    d.key a t ∉ (d.witness i).support := by
  intro h
  have hle : d.level t ≤ (d.witness i).support.sup rank := Finset.le_sup (f := rank) h
  exact Nat.not_succ_le_self _ (ht.trans hle)

open scoped Classical in
private def label (i : d.Cut) (z : ℤ) : Label :=
  if z + i.2 = i.1.val.2.1 then .inl (some false)
  else if z + i.2 = i.1.val.2.2 then .inl (some true)
  else if z + i.2 ∈ i.1.val.1 then
    .inl (Sum.elim id (fun _ ↦ none) (d.h (d.name i) (z + i.2)))
  else d.h (d.name i) (z + i.2)

private def Raw (i : d.Cut) (z : ℤ) (b : Label) : Prop :=
  z + i.2 ≠ i.1.val.2.1 ∧ z + i.2 ≠ i.1.val.2.2 ∧ d.h (d.name i) (z + i.2) = b

private theorem bit {i : d.Cut} {z : ℤ} {b : Vertex} (h : d.Raw i z (.inl b)) :
    d.label i z = .inl b := by
  obtain ⟨hx, hy, hc⟩ := h
  simp only [label, ne_eq, hx, ↓reduceIte, hy, hc, Sum.elim_inl, id_eq, ite_self]

private theorem boundary {i : d.Cut} {z : ℤ} {b : Label}
    (hz : z + i.2 ∉ i.1.val.1) (h : d.Raw i z b) :
    d.label i z = b := by
  obtain ⟨hx, hy, hc⟩ := h
  simp only [label, ne_eq, hx, ↓reduceIte, hy, hz, hc]

private theorem realize (a : ℤ) {S : Set ℤ} (hS : S ∈ d.F) (E : Finset Index)
    (v : Index → Label) (K : Finset d.Cut) (w : d.Cut → Label)
    (hk : ∀ t ∈ K, d.key a t ∉ E) :
    ∃ z ∈ S, z ∈ pattern (shifts d.h) id E v ∧ ∀ t ∈ K, d.Raw t (z - a) (w t) := by
  classical
  let bad := ((fun t : d.Cut ↦ t.1.val.2.1 + a - t.2) '' (K : Set d.Cut)) ∪
    ((fun t : d.Cut ↦ t.1.val.2.2 + a - t.2) '' (K : Set d.Cut))
  have hb : bad.Finite := (K.finite_toSet.image _).union (K.finite_toSet.image _)
  obtain ⟨z, ⟨hz, hn⟩, hp⟩ := d.ind (E ∪ K.image (d.key a)) (subset_univ _)
    (fun j ↦ if j ∈ E then v j else Function.extend (d.key a) w (fun _ ↦ .inl none) j)
    _ (inter_mem hS (d.free hb.compl_mem_cofinite))
  refine ⟨z, hz, fun j hj ↦ ?_, fun t ht ↦ ⟨?_, ?_, ?_⟩⟩
  · simpa only [ite_eq_left hj] using hp j (Finset.mem_union_left _ hj)
  · intro e
    exact hn (Or.inl ⟨t, ht, by dsimp only; omega⟩)
  · intro e
    exact hn (Or.inr ⟨t, ht, by dsimp only; omega⟩)
  · rw [show z - a + t.2 = z + (t.2 - a) by omega]
    change shifts d.h (d.key a t) (id z) = w t
    simpa only [ite_eq_right (hk t ht), (d.key_injective a).extend_apply] using
      hp (d.key a t) (Finset.mem_union_right _ (Finset.mem_image_of_mem (d.key a) ht))

private def core : Filter ℤ := ⨆ a : ℤ, Filter.map (fun z ↦ z - a) d.F

private theorem mem_core (S : Set ℤ) :
    S ∈ d.core ↔ ∀ a : ℤ, {z | z - a ∈ S} ∈ d.F :=
  Filter.mem_iSup

private theorem original {S : Set ℤ} (hS : S ∈ d.core) : S ∈ d.F := by
  simpa only [sub_zero, ofPred_mem_eq] using (d.mem_core S).mp hS 0

end Data

/-- On the integers there are path-valued ranked cuts closed under translation.
Filter members realize all finite vertex prescriptions, allowing any label at
one cut of minimal rank. Each nonmember admits a cut taking only vertex labels
on that set and taking opposite extreme values at any prescribed pair. -/
public theorem exists_cuts :
    ∃ (I : Type) (c : I → ℤ → Option Bool ⊕ Bool) (r : I → ℕ) (F : Filter ℤ),
      (∀ S ∈ F, Set.Nontrivial S) ∧
      (∀ S ∈ F, ∀ (K : Finset I) (v : I → Option Bool),
        ∃ x ∈ S, ∀ t ∈ K, c t x = .inl (v t)) ∧
      (∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Option Bool) (b : Option Bool ⊕ Bool),
        i ∉ K → (∀ t ∈ K, r i ≤ r t) →
        ∃ x ∈ S, c i x = b ∧ ∀ t ∈ K, c t x = .inl (v t)) ∧
      (∀ S ∉ F, ∀ x y, x ≠ y → ∃ i, c i x = .inl (some false) ∧ c i y = .inl (some true) ∧
        ∀ z ∈ S, ∃ v, c i z = .inl v) ∧
      (∀ a : ℤ, ∀ i, ∃ j, ∀ z, c i (z + a) = c j z) := by
  classical
  obtain ⟨d⟩ := has_data
  refine ⟨d.Cut, d.label, d.level, d.core, ?_, ?_, ?_, ?_, ?_⟩
  · intro S hS
    have : d.F.NeBot := d.ind.neBot
    obtain ⟨x, hx⟩ := d.F.nonempty_of_mem (d.original hS)
    obtain ⟨y, hy, hn⟩ := d.F.nonempty_of_mem
      (inter_mem (d.original hS) (d.free (finite_singleton x).compl_mem_cofinite))
    exact ⟨y, hy, x, hx, hn⟩
  · intro S hS K v
    obtain ⟨z, hz, -, h⟩ := d.realize 0 (d.original hS) ∅ (fun _ ↦ .inl none) K
      (fun t ↦ .inl (v t)) (by simp)
    simp only [sub_zero] at h
    exact ⟨z, hz, fun t ht ↦ d.bit (h t ht)⟩
  · intro S hS i K v l hi hr
    let b := d.witness i
    have hk : ∀ t ∈ insert i K, d.key i.2 t ∉ b.support := by
      intro t ht
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact d.fresh _ le_rfl
      · exact d.fresh _ (hr t ht)
    have hs := (d.mem_core S).mp hS i.2
    obtain ⟨z, ⟨hz, hb⟩, hp, h⟩ := d.realize i.2 (inter_mem hs b.mem) b.support b.value
      (insert i K) (fun t ↦ if t = i then l else .inl (v t)) hk
    refine ⟨z - i.2, hz, d.boundary ?_ ?_, fun t ht ↦ d.bit ?_⟩
    · rw [sub_add_cancel]
      exact b.avoid z hb hp
    · simpa only [ite_true, eq_self] using h i (Finset.mem_insert_self _ _)
    · have hn : t ≠ i := fun he ↦ hi (he ▸ ht)
      simpa only [ite_eq_right hn] using h t (Finset.mem_insert_of_mem ht)
  · intro S hS x y hxy
    obtain ⟨a, ha⟩ := not_forall.mp (mt (d.mem_core S).mpr hS)
    let i : d.Cut := (⟨({z | z - a ∈ S}, x + a, y + a), ha,
      fun e ↦ hxy (add_right_cancel e)⟩, a)
    refine ⟨i, ?_, ?_, fun z hz ↦ ?_⟩
    · simp only [Data.label, ↓reduceIte, i]
    · simp only [Data.label, add_left_inj, hxy.symm, ↓reduceIte, i]
    · simp only [Data.label, mem_ofPred_eq, add_sub_cancel_right, hz, ↓reduceIte, i]
      split_ifs <;> exact ⟨_, rfl⟩
  · intro a i
    refine ⟨(i.1, a + i.2), fun z ↦ ?_⟩
    simp only [Data.label, Data.name, Data.level, Data.witness, add_assoc]

end TopologyByExample.FilterCuts.Translation

end
