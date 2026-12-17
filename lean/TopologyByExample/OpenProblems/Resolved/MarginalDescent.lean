/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55

/-!
# U-3-surjectivity alone does not imply effective descent (TBE-OP-2685)

In the base space every aₙ converges to every bₘ, and every point converges to c.
The total space consists of copies of the base with some convergences deleted.
In the main copy we delete the diagonal convergences from aₙ to bₙ.
In auxiliary copy m we delete all convergences from bₙ to c except for n = m.

A free ultrafilter of diagonal convergences cannot lift to any single copy with
a limit over c. Its marginals can lift separately. The Fubini product with
itself re-pairs the a's and b's off the diagonal, preserving both marginals.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.MarginalDescent

open Set Filter Topology Opit2Ch38To55

private inductive Y where
  | a (n : ℕ)
  | b (n : ℕ)
  | c

open Y

private structure X where
  tag : Option ℕ
  pt : Y

private def sectionAt (i : Option ℕ) (y : Y) : X := ⟨i, y⟩

private def down : Y → Y → Prop
  | _, c => True
  | a _, b _ => True
  | x, y => x = y

private def allowed : Option ℕ → Y → Y → Prop
  | none, a n, b m => n ≠ m
  | some m, b n, c => n = m
  | _, _, _ => True

private def below (x y : X) : Prop :=
  x.tag = y.tag ∧ down x.pt y.pt ∧ allowed y.tag x.pt y.pt

@[instance_reducible]
private def relTop {A : Type} (R : A → A → Prop) : TopologicalSpace A where
  IsOpen U := ∀ y ∈ U, ∀ x, R x y → x ∈ U
  isOpen_univ := fun _ _ _ _ => mem_univ _
  isOpen_inter _ _ hu hv := fun y hy x h => ⟨hu y hy.1 x h, hv y hy.2 x h⟩
  isOpen_sUnion _ hs := by
    rintro y ⟨U, hu, hy⟩ x h
    exact ⟨U, hu, hs U hu y hy x h⟩

private instance : TopologicalSpace Y := relTop down
private instance : TopologicalSpace X := relTop below

private theorem conv_rel {A : Type} (R : A → A → Prop)
    (hr : ∀ a, R a a) (ht : ∀ a b c, R a b → R b c → R a c)
    (u : Ultrafilter A) (z : A) :
    (u : Filter A) ≤ @nhds A (relTop R) z ↔ {w | R w z} ∈ u := by
  let : TopologicalSpace A := relTop R
  have ho : IsOpen {w | R w z} := fun b hb a ha => ht a b z ha hb
  refine ⟨fun h => h (ho.mem_nhds (hr z)), ?_⟩
  intro h U hU
  obtain ⟨V, hv, hop, hz⟩ := mem_nhds_iff.mp hU
  exact Filter.mem_of_superset h (fun a ha => hv (hop z hz a ha))

private theorem convY (u : Ultrafilter Y) (z : Y) :
    (u : Filter Y) ≤ 𝓝 z ↔ {w | down w z} ∈ u := by
  refine conv_rel down ?_ ?_ u z
  · intro y
    cases y <;> simp [down]
  · intro x y z
    cases x <;> cases y <;> cases z <;> simp [down] <;> grind

private theorem convX (u : Ultrafilter X) (z : X) :
    (u : Filter X) ≤ 𝓝 z ↔ {w | below w z} ∈ u := by
  refine conv_rel below ?_ ?_ u z
  · rintro ⟨i, y⟩
    cases i <;> cases y <;> simp [below, down, allowed]
  · rintro ⟨i, x⟩ ⟨j, y⟩ ⟨k, z⟩
    simp only [below]
    rintro ⟨rfl, h₁, h₂⟩ ⟨rfl, h₃, h₄⟩
    cases i <;> cases x <;> cases y <;> cases z <;>
      simp_all [down, allowed]

private theorem section_conv (i : Option ℕ) {u : Ultrafilter Y} {z : Y}
    (h : (u : Filter Y) ≤ 𝓝 z) (ha : {w | allowed i w z} ∈ u) :
    (u.map (sectionAt i) : Filter X) ≤ 𝓝 (sectionAt i z) := by
  apply (convX _ _).mpr
  rw [Ultrafilter.mem_map]
  exact Filter.mem_of_superset (Filter.inter_mem ((convY _ _).mp h) ha)
    (fun _ hw => ⟨rfl, hw⟩)

private def lifts (i : Option ℕ) (p : ConvSpace Y) : Prop :=
  {w | allowed i w p.val.2} ∈ p.val.1

private theorem off_diagonal (p : ConvSpace Y) (h : ¬ lifts none p) :
    ∃ n, p.val.1 = pure (a n) ∧ p.val.2 = b n := by
  have hbad : {w | allowed none w p.val.2}ᶜ ∈ p.val.1 :=
    Ultrafilter.compl_mem_iff_notMem.mpr h
  generalize p.val.2 = z at hbad
  cases z with
  | a m =>
    have h₀ := Ultrafilter.nonempty_of_mem hbad
    obtain ⟨w, hw⟩ := h₀
    cases w <;> simp [allowed] at hw
  | c =>
    obtain ⟨w, hw⟩ := Ultrafilter.nonempty_of_mem hbad
    cases w <;> simp [allowed] at hw
  | b n =>
    refine ⟨n, Ultrafilter.eq_of_le (le_pure_iff.mpr ?_), rfl⟩
    refine Filter.mem_of_superset hbad ?_
    intro z
    cases z <;> simp [allowed]

private theorem map_eq_on {A B : Type} (W : Ultrafilter A) (S : Set A) (hS : S ∈ W)
    {f g : A → B} (h : ∀ a ∈ S, f a = g a) : W.map f = W.map g := by
  apply Ultrafilter.eq_of_le
  intro U hU
  change g ⁻¹' U ∈ W at hU
  change f ⁻¹' U ∈ W
  refine Filter.mem_of_superset (Filter.inter_mem hS hU) ?_
  rintro x ⟨hx, hux⟩
  change f x ∈ U
  rw [h x hx]
  exact hux

private theorem repair (W : Ultrafilter (ConvSpace Y))
    (hfree : ∀ n, W.map (fun p => p.val.2) ≠ pure (b n)) :
    ∃ W' : Ultrafilter (ConvSpace Y),
      W'.map (fun p => p.val.1) = W.map (fun p => p.val.1) ∧
      W'.map (fun p => p.val.2) = W.map (fun p => p.val.2) ∧
      {p | lifts none p} ∈ W' := by
  classical
  by_cases ok : {p | lifts none p} ∈ W
  · exact ⟨W, rfl, rfl, ok⟩
  let B := {p | lifts none p}ᶜ
  have hB : B ∈ W := Ultrafilter.compl_mem_iff_notMem.mpr ok
  let P := W.bind fun p => W.map (Prod.mk p)
  have hP (U : Set (ConvSpace Y × ConvSpace Y)) :
      U ∈ P ↔ {p | {q | (p, q) ∈ U} ∈ W} ∈ W := Iff.rfl
  let S := {r : ConvSpace Y × ConvSpace Y | r.1 ∈ B ∧ r.2 ∈ B ∧ r.1.val.2 ≠ r.2.val.2}
  have hS : S ∈ P := by
    apply (hP _).mpr
    refine Filter.mem_of_superset hB ?_
    intro p hp
    obtain ⟨n, _, hn⟩ := off_diagonal p hp
    have hne : {q : ConvSpace Y | q.val.2 = b n}ᶜ ∈ W := by
      apply Ultrafilter.compl_mem_iff_notMem.mpr
      intro he
      exact hfree n (Ultrafilter.eq_of_le (le_pure_iff.mpr he))
    exact Filter.mem_of_superset (Filter.inter_mem hB hne) fun q hq =>
      ⟨hp, hq.1, fun he => hq.2 (he.symm.trans hn)⟩
  have hs (r : ConvSpace Y × ConvSpace Y) (hr : r ∈ S) :
      (r.1.val.1 : Filter Y) ≤ 𝓝 r.2.val.2 ∧ {w | allowed none w r.2.val.2} ∈ r.1.val.1 := by
    obtain ⟨n, hu, hn⟩ := off_diagonal r.1 hr.1
    obtain ⟨m, _, hm⟩ := off_diagonal r.2 hr.2.1
    rw [convY, hu, hm]
    exact ⟨trivial, fun he => hr.2.2 (hn.trans ((congrArg b he).trans hm.symm))⟩
  let pair (r : ConvSpace Y × ConvSpace Y) : ConvSpace Y :=
    if h : r ∈ S then ⟨(r.1.val.1, r.2.val.2), (hs r h).1⟩ else r.1
  refine ⟨P.map pair, ?_, ?_, ?_⟩
  · rw [Ultrafilter.map_map]
    apply Ultrafilter.eq_of_le
    intro U hU
    apply (hP _).mpr
    refine Filter.mem_of_superset hU fun p hp => ?_
    refine Filter.mem_of_superset Filter.univ_mem fun q _ => ?_
    change (pair (p, q)).val.1 ∈ U
    unfold pair
    split <;> exact hp
  · rw [Ultrafilter.map_map,
      map_eq_on P S hS (f := (fun p : ConvSpace Y => p.val.2) ∘ pair)
        (g := fun r => r.2.val.2) (by
        intro r hr
        simp [pair, hr])]
    apply Ultrafilter.eq_of_le
    intro U hU
    exact (hP _).mpr (Filter.mem_of_superset Filter.univ_mem (fun _ _ => hU))
  · rw [Ultrafilter.mem_map]
    refine Filter.mem_of_superset hS fun r hr => ?_
    change lifts none (pair r)
    rw [show pair r = ⟨(r.1.val.1, r.2.val.2), (hs r hr).1⟩ by simp [pair, hr]]
    exact (hs r hr).2

private theorem choose_sheet (W : Ultrafilter (ConvSpace Y)) (v : Ultrafilter Y) (y : Y)
    (hv : (v : Filter Y) ≤ 𝓝 y) (hw : W.map (fun p => p.val.2) = v) :
    ∃ (i : Option ℕ) (W' : Ultrafilter (ConvSpace Y)),
      {z | allowed i z y} ∈ v ∧
      W'.map (fun p => p.val.1) = W.map (fun p => p.val.1) ∧
      W'.map (fun p => p.val.2) = v ∧ {p | lifts i p} ∈ W' := by
  have aux (m : ℕ) (p : ConvSpace Y) (hp : p.val.2 ≠ c) : lifts (some m) p := by
    unfold lifts
    refine Filter.mem_of_superset Filter.univ_mem ?_
    intro z _
    change allowed (some m) z p.val.2
    generalize p.val.2 = t at hp ⊢
    cases t <;> cases z <;> simp_all [allowed]
  by_cases hy : y = c
  · subst y
    by_cases he : ∃ m, v = pure (b m)
    · obtain ⟨m, rfl⟩ := he
      refine ⟨some m, W, rfl, rfl, hw, ?_⟩
      have hs : {b m} ∈ W.map (fun p => p.val.2) := by rw [hw]; rfl
      rw [Ultrafilter.mem_map] at hs
      exact Filter.mem_of_superset hs fun p hp => aux m p (by
        change p.val.2 = b m at hp
        rw [hp]
        simp)
    · obtain ⟨W', h₁, h₂, hgood⟩ := repair W (fun m hm => he ⟨m, hw.symm.trans hm⟩)
      refine ⟨none, W', ?_, h₁, h₂.trans hw, hgood⟩
      refine Filter.mem_of_superset Filter.univ_mem ?_
      intro z _
      cases z <;> trivial
  · refine ⟨some 0, W, ?_, rfl, hw, ?_⟩
    · refine Filter.mem_of_superset Filter.univ_mem ?_
      intro z _
      cases y <;> cases z <;> simp_all [allowed]
    · have hs : {z | down z y} ∈ W.map (fun p => p.val.2) := by
        rw [hw]
        exact (convY _ _).mp hv
      rw [Ultrafilter.mem_map] at hs
      refine Filter.mem_of_superset hs fun p hp => aux 0 p ?_
      change down p.val.2 y at hp
      intro hc
      rw [hc] at hp
      cases y <;> simp_all [down]

private theorem marginal : IsUThreeSurjective X.pt := by
  classical
  refine ⟨continuous_def.mpr ?_, fun y => ⟨sectionAt none y, rfl⟩, ?_⟩
  · intro U ho y hy x hx
    exact ho y.pt hy x.pt hx.2.1
  rintro Ψ v y hv ⟨W, h₁, h₂⟩
  obtain ⟨i, W', ha, hfst, hsnd, hgood⟩ := choose_sheet W v y hv h₂
  let lift (p : ConvSpace Y) : ConvSpace X :=
    if h : lifts i p then
      ⟨(p.val.1.map (sectionAt i), sectionAt i p.val.2), section_conv i p.property h⟩
    else ⟨(pure (sectionAt i p.val.2), sectionAt i p.val.2), pure_le_nhds _⟩
  let U := W'.map lift
  refine ⟨U.map (fun p => p.val.1), v.map (sectionAt i), sectionAt i y,
    section_conv i hv ha, ⟨U, rfl, ?_⟩, rfl, ?_, ?_⟩
  · unfold U
    rw [Ultrafilter.map_map, ← hsnd, Ultrafilter.map_map]
    apply map_eq_on W' _ hgood
    intro p hp
    change lifts i p at hp
    simp [lift, hp]
  · rw [Ultrafilter.map_map]
    exact Ultrafilter.map_id _
  · unfold U
    rw [Ultrafilter.map_map, Ultrafilter.map_map, ← h₁, ← hfst]
    apply map_eq_on W' _ hgood
    intro p hp
    change lifts i p at hp
    change (lift p).val.1.map X.pt = p.val.1
    simp only [lift, dite_eq_left hp, Ultrafilter.map_map]
    exact Ultrafilter.map_id _

private def diag (n : ℕ) : ConvSpace Y :=
  ⟨(pure (a n), b n), (convY _ _).mpr trivial⟩

private theorem no_diag (p : ConvSpace X) (n : ℕ) (h₁ : p.val.1.map X.pt = pure (a n))
    (h₂ : p.val.2.pt = b n) : p.val.2.tag ≠ none := by
  intro ht
  have ha : {a n} ∈ p.val.1.map X.pt := by rw [h₁]; rfl
  rw [Ultrafilter.mem_map] at ha
  obtain ⟨x, hx, h⟩ := Filter.nonempty_of_mem (Filter.inter_mem ha ((convX _ _).mp p.property))
  have hu := h.2.2
  change x.pt = a n at hx
  rw [ht, h₂, hx] at hu
  exact hu rfl

private theorem no_joint : ¬ IsEffectiveDescentMap X.pt := by
  intro h
  let V := TbeOp3077.v.map diag
  let v := TbeOp3077.v.map b
  have hv : (v : Filter Y) ≤ 𝓝 c := by
    apply (convY _ _).mpr
    refine Filter.mem_of_superset (Filter.univ_mem (f := (v : Filter Y))) ?_
    intro z _
    cases z <;> trivial
  obtain ⟨U, u, x, hu, hx, -, hU, hV⟩ :=
    h.2.2.2 V v c hv (Ultrafilter.map_map _ _ _)
  have htag : {z | below z x} ∈ U.map (fun p => p.val.2) := by
    rw [hU]
    exact (convX _ _).mp hu
  rw [Ultrafilter.mem_map] at htag
  let F (p : ConvSpace X) := (p.val.1.map X.pt, p.val.2.pt)
  have hpair (S : Set ℕ) (hs : S ∈ TbeOp3077.v) :
      {p : ConvSpace X | ∃ n ∈ S, F p = (diag n).val} ∈ U := by
    have hm : (fun n => (diag n).val) '' S ∈ U.map F := by
      change _ ∈ U.map (fun p => (p.val.1.map X.pt, p.val.2.pt))
      rw [hV]
      unfold V
      rw [Ultrafilter.map_map, Ultrafilter.mem_map]
      exact Filter.mem_of_superset hs fun n hn => ⟨n, hn, rfl⟩
    rw [Ultrafilter.mem_map] at hm
    exact Filter.mem_of_superset hm fun _ ⟨n, hn, he⟩ => ⟨n, hn, he.symm⟩
  cases ht : x.tag with
  | none =>
    obtain ⟨p, hp, n, -, he⟩ := Filter.nonempty_of_mem
      (Filter.inter_mem htag (hpair univ Filter.univ_mem))
    exact no_diag p n (congrArg Prod.fst he) (congrArg Prod.snd he) (hp.1.trans ht)
  | some m =>
    have hco : {m}ᶜ ∈ TbeOp3077.v := Ultrafilter.compl_mem_iff_notMem.mpr fun hmem =>
      TbeOp3077.infinite_of_mem_v hmem (finite_singleton _)
    obtain ⟨p, hp, n, hn, he⟩ := Filter.nonempty_of_mem
      (Filter.inter_mem htag (hpair _ hco))
    have hr := hp.2.2
    have hb : p.val.2.pt = b n := congrArg Prod.snd he
    rw [ht, hx, hb] at hr
    exact hn hr

/-- TBE-OP-2685. The two marginal ultrafilters do not determine a joint lift. -/
public theorem op2685 : ¬ ClementinoHofmannUThreeSurjectiveIsEffectiveDescent :=
  fun h => no_joint (h X Y X.pt marginal)

end TopologyByExample.OpenProblems.Solutions.MarginalDescent
