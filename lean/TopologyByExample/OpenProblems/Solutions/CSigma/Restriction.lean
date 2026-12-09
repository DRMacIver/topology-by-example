/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Scott

/-!
# Sub-dcpos with the same Scott-closed sets

Let `D` be a dcpo and `P ⊆ D` a sub-dcpo (closed under directed suprema computed in `D`). Chen and
He (*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191,
preprint, Definition 3.3 and Proposition 3.4) give two sufficient conditions for restriction
`C ↦ C ∩ P` to be an order isomorphism from the Scott-closed sets of `D` to those of `P`:

* *directed lifting*: whenever `p ∈ P` lies below the supremum of a directed set `E ⊆ D`, `p` is
  the supremum of a directed set `B ⊆ P` each member of which lies below a member of `E`;
* *density*: a Scott-closed set of `D` containing every point of `P` below `x` contains `x`
  (Chen–He's condition (SD), which they derive from *bridge density*).

`IsTwoEquable` packages the three conditions, and `isDcpo_and_areScottClosedIso` proves that `P`,
with the induced order, is a dcpo whose Scott-closed-set lattice is isomorphic to that of `D`.
The inverse of restriction is `C ↦ {x | every point of P below x lies in C}`, the set `H_C` of
the proof of Chen–He's Proposition 3.4; we use it directly instead of passing through Scott
closures and their Theorem 3.2. `not_arePosetIso_of_top` records that a poset with a top is not
isomorphic to one without.

The file also contains two general order-theoretic tools used in the counterexamples: an upper
bound for finitely many members of a directed set, and the fact that if a directed set is covered
by finitely many classes then one class is cofinal (`exists_cofinal_fiber`). The latter replaces
Chen–He's passage to cofinal subsequences of increasing sequences in countable dcpos.

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {D : Type} [PartialOrder D]

/-! ### Directed sets -/

/-- Finitely many members of a nonempty directed set have an upper bound in the set. -/
theorem DirectedOn.exists_ub_finset {A : Set D} (hA : DirectedOn (· ≤ ·) A) (hne : A.Nonempty)
    (s : Finset D) (hs : ∀ x ∈ s, x ∈ A) : ∃ u ∈ A, ∀ x ∈ s, x ≤ u := by
  classical
  induction s using Finset.induction_on with
  | empty => obtain ⟨u, hu⟩ := hne; exact ⟨u, hu, by simp⟩
  | insert a s _ ih =>
    obtain ⟨u, huA, hu⟩ := ih fun x hx ↦ hs x (Finset.mem_insert_of_mem hx)
    obtain ⟨v, hvA, hav, huv⟩ := hA a (hs a (Finset.mem_insert_self a s)) u huA
    refine ⟨v, hvA, fun x hx ↦ ?_⟩
    rcases Finset.mem_insert.1 hx with rfl | hx
    · exact hav
    · exact (hu x hx).trans huv

/-- If a nonempty directed set is covered by finitely many classes (the fibres of `f` over a
finite set `S`), then some class is cofinal in it. -/
theorem exists_cofinal_fiber {β : Type*} {A : Set D} (hA : DirectedOn (· ≤ ·) A)
    (hne : A.Nonempty) (f : D → β) (S : Finset β) (hf : ∀ a ∈ A, f a ∈ S) :
    ∃ c, ∀ a ∈ A, ∃ b ∈ A, f b = c ∧ a ≤ b := by
  classical
  by_contra hcon
  push Not at hcon
  choose g hgA hg using hcon
  obtain ⟨u, huA, hu⟩ := DirectedOn.exists_ub_finset hA hne (S.image g) (by
    intro x hx
    obtain ⟨c, -, rfl⟩ := Finset.mem_image.1 hx
    exact hgA c)
  exact hg (f u) u huA rfl (hu _ (Finset.mem_image_of_mem g (hf u huA)))

/-- A cofinal subset of a directed set is directed. -/
theorem DirectedOn.of_cofinal {A C : Set D} (hA : DirectedOn (· ≤ ·) A) (hCA : C ⊆ A)
    (hcof : ∀ a ∈ A, ∃ c ∈ C, a ≤ c) : DirectedOn (· ≤ ·) C := by
  intro x hx y hy
  obtain ⟨z, hzA, hxz, hyz⟩ := hA x (hCA hx) y (hCA hy)
  obtain ⟨c, hc, hzc⟩ := hcof z hzA
  exact ⟨c, hc, hxz.trans hzc, hyz.trans hzc⟩

/-- A cofinal subset of a set has the same least upper bounds. -/
theorem isLUB_iff_of_cofinal {A C : Set D} (hCA : C ⊆ A) (hcof : ∀ a ∈ A, ∃ c ∈ C, a ≤ c)
    {x : D} : IsLUB C x ↔ IsLUB A x := by
  have hub : upperBounds C = upperBounds A := by
    ext u
    refine ⟨fun hu a ha ↦ ?_, fun hu c hc ↦ hu (hCA hc)⟩
    obtain ⟨c, hc, hac⟩ := hcof a ha
    exact hac.trans (hu hc)
  unfold IsLUB IsLeast lowerBounds
  rw [hub]

/-- In a set with a greatest element, that element is the least upper bound. -/
theorem isLUB_of_isGreatest {A : Set D} {x : D} (h : IsGreatest A x) : IsLUB A x :=
  h.isLUB

/-! ### Scott-closed sets -/

/-- The empty set is Scott-closed. -/
theorem scottClosed_empty : ScottClosed (∅ : Set D) :=
  ⟨isLowerSet_empty, fun _ hd hne _ _ _ ↦ by
    obtain ⟨x, hx⟩ := hne
    exact absurd (hd hx) (notMem_empty x)⟩

/-- The union of two Scott-closed sets is Scott-closed. -/
theorem ScottClosed.union {A B : Set D} (hA : ScottClosed A) (hB : ScottClosed B) :
    ScottClosed (A ∪ B) := by
  refine ⟨hA.1.union hB.1, fun d hd hne hdir x hx ↦ ?_⟩
  by_cases hdA : ∀ a ∈ d, ∃ b ∈ d, a ≤ b ∧ b ∈ A
  · -- the part of `d` in `A` is cofinal
    let C := d ∩ A
    have hCd : C ⊆ d := inter_subset_left
    have hcof : ∀ a ∈ d, ∃ c ∈ C, a ≤ c := fun a ha ↦ by
      obtain ⟨b, hb, hab, hbA⟩ := hdA a ha
      exact ⟨b, ⟨hb, hbA⟩, hab⟩
    obtain ⟨a, ha⟩ := hne
    obtain ⟨c, hc, -⟩ := hcof a ha
    exact Or.inl (hA.2 inter_subset_right ⟨c, hc⟩ (DirectedOn.of_cofinal hdir hCd hcof)
      ((isLUB_iff_of_cofinal hCd hcof).2 hx))
  · push Not at hdA
    obtain ⟨a, ha, haA⟩ := hdA
    let C := d ∩ Ici a
    have hCd : C ⊆ d := inter_subset_left
    have hcof : ∀ b ∈ d, ∃ c ∈ C, b ≤ c := fun b hb ↦ by
      obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
      exact ⟨c, ⟨hc, hac⟩, hbc⟩
    have hCB : C ⊆ B := fun c hc ↦ by
      rcases hd hc.1 with h | h
      · exact absurd h (haA c hc.1 hc.2)
      · exact h
    exact Or.inr (hB.2 hCB ⟨a, ha, le_rfl⟩ (DirectedOn.of_cofinal hdir hCd hcof)
      ((isLUB_iff_of_cofinal hCd hcof).2 hx))

/-! ### Sub-dcpos and restriction -/

/-- The three conditions of Chen–He's Proposition 3.4 for a subset `P` of a poset `D`: `P` is a
sub-dcpo, has directed lifting, and is dense in the sense of condition (SD). -/
structure IsTwoEquable (P : Set D) : Prop where
  /-- `P` is closed under directed suprema computed in `D`. -/
  subDcpo : DirSupClosed P
  /-- Directed lifting. -/
  lifting : ∀ E : Set D, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ x, IsLUB E x → ∀ p ∈ P, p ≤ x →
    ∃ B ⊆ P, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B p ∧ ∀ b ∈ B, ∃ e ∈ E, b ≤ e
  /-- Density: a Scott-closed set containing every point of `P` below `x` contains `x`. -/
  dense : ∀ x : D, ∀ G : Set D, ScottClosed G → (∀ p ∈ P, p ≤ x → p ∈ G) → x ∈ G

variable {P : Set D}

/-- A sub-dcpo of a dcpo is a dcpo in the induced order. -/
theorem isDcpo_subtype (hD : IsDcpo D) (hP : DirSupClosed P) : IsDcpo P := by
  intro A hne hdir
  have hne' : (Subtype.val '' A).Nonempty := hne.image _
  have hdir' : DirectedOn (· ≤ ·) (Subtype.val '' A) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨c, ⟨c, hc, rfl⟩, hac, hbc⟩
  obtain ⟨s, hs1, hs2⟩ := hD _ hne' hdir'
  have hsP : s ∈ P := hP (by rintro _ ⟨a, -, rfl⟩; exact a.property) hne' hdir'
    ⟨by rintro _ ⟨a, ha, rfl⟩; exact hs1 _ ⟨a, ha, rfl⟩,
      fun u hu ↦ hs2 u fun a ha ↦ hu ha⟩
  refine ⟨⟨s, hsP⟩, fun a ha ↦ hs1 a ⟨a, ha, rfl⟩, fun u hu ↦ ?_⟩
  exact hs2 u (by rintro _ ⟨a, ha, rfl⟩; exact hu a ha)

/-- A directed subset of `P` whose supremum in `D` lies in `P` has the same supremum in `P`. -/
theorem isLUB_subtype {B : Set D} (hBP : B ⊆ P) {p : D} (hp : p ∈ P) (hB : IsLUB B p) :
    IsLUB {b : P | b.val ∈ B} ⟨p, hp⟩ :=
  ⟨fun _ hb ↦ hB.1 hb, fun _ hu ↦ hB.2 fun b hb ↦ hu (show (⟨b, hBP hb⟩ : P).val ∈ B from hb)⟩

/-- The inverse of restriction: the points all of whose `P`-predecessors lie in `C`. -/
def hull (P : Set D) (C : Set P) : Set D := {x | ∀ p (hp : p ∈ P), p ≤ x → (⟨p, hp⟩ : P) ∈ C}

/-- Under directed lifting, `hull P C` is Scott-closed whenever `C` is Scott-closed in `P`. -/
theorem scottClosed_hull (h : IsTwoEquable P) {C : Set P} (hC : ScottClosed C) :
    ScottClosed (hull P C) := by
  refine ⟨fun x y hyx hx p hp hpy ↦ hx p hp (hpy.trans hyx), fun E hE hne hdir x hx ↦ ?_⟩
  intro p hp hpx
  obtain ⟨B, hBP, hBne, hBdir, hBp, hBE⟩ := h.lifting E hne hdir x hx p hp hpx
  have hBne' : {b : P | b.val ∈ B}.Nonempty := by
    obtain ⟨b, hb⟩ := hBne; exact ⟨⟨b, hBP hb⟩, hb⟩
  have hBdir' : DirectedOn (· ≤ ·) {b : P | b.val ∈ B} := by
    intro a ha b hb
    obtain ⟨c, hc, hac, hbc⟩ := hBdir a.val ha b.val hb
    exact ⟨⟨c, hBP hc⟩, hc, hac, hbc⟩
  refine hC.2 (fun b hb ↦ ?_) hBne' hBdir' (isLUB_subtype hBP hp hBp)
  obtain ⟨e, heE, hbe⟩ := hBE b.val hb
  exact hE heE b.val b.property hbe

/-- In a dcpo, the supremum in a sub-dcpo `P` of a directed subset of `P` is its supremum in
`D`. -/
theorem isLUB_val_of_isLUB (hD : IsDcpo D) (hP : DirSupClosed P) {A : Set P} (hne : A.Nonempty)
    (hdir : DirectedOn (· ≤ ·) A) {s : P} (hs : IsLUB A s) : IsLUB (Subtype.val '' A) s.val := by
  have hne' : (Subtype.val '' A).Nonempty := hne.image _
  have hdir' : DirectedOn (· ≤ ·) (Subtype.val '' A) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨c, ⟨c, hc, rfl⟩, hac, hbc⟩
  obtain ⟨u, hu1, hu2⟩ := hD _ hne' hdir'
  have hu : IsLUB (Subtype.val '' A) u := ⟨fun a ha ↦ hu1 a ha, fun v hv ↦ hu2 v fun a ha ↦ hv ha⟩
  have huP : u ∈ P := hP (by rintro _ ⟨a, -, rfl⟩; exact a.property) hne' hdir' hu
  have h1 : s ≤ ⟨u, huP⟩ := hs.2 fun a ha ↦ hu.1 ⟨a, ha, rfl⟩
  have h2 : u ≤ s.val := hu.2 (by rintro _ ⟨a, ha, rfl⟩; exact hs.1 ha)
  have : s.val = u := le_antisymm h1 h2
  rw [this]; exact hu

/-- Restriction of a Scott-closed set of a dcpo `D` to a sub-dcpo `P` is Scott-closed in `P`. -/
theorem scottClosed_restrict (hD : IsDcpo D) (hP : DirSupClosed P) {G : Set D}
    (hG : ScottClosed G) : ScottClosed {p : P | p.val ∈ G} := by
  refine ⟨fun a b hba ha ↦ hG.1 hba ha, fun A hA hne hdir s hs ↦ ?_⟩
  have hdir' : DirectedOn (· ≤ ·) (Subtype.val '' A) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨c, ⟨c, hc, rfl⟩, hac, hbc⟩
  exact hG.2 (by rintro _ ⟨a, ha, rfl⟩; exact hA ha) (hne.image _) hdir'
    (isLUB_val_of_isLUB hD hP hne hdir hs)

/-- Restriction is inverted by `hull`, on Scott-closed sets of `P`. -/
theorem restrict_hull {C : Set P} (hC : ScottClosed C) : {p : P | p.val ∈ hull P C} = C := by
  ext p
  exact ⟨fun h ↦ h p.val p.property le_rfl, fun h q hq hqp ↦
    hC.1 (show (⟨q, hq⟩ : P) ≤ p from hqp) h⟩

/-- `hull` inverts restriction, on Scott-closed sets of `D`, under density. -/
theorem hull_restrict (h : IsTwoEquable P) {G : Set D} (hG : ScottClosed G) :
    hull P {p : P | p.val ∈ G} = G := by
  ext x
  exact ⟨fun hx ↦ h.dense x G hG fun p hp hpx ↦ hx p hp hpx,
    fun hx p _ hpx ↦ hG.1 hpx hx⟩

/-- **Chen–He, Proposition 3.4.** A subset `P` of a dcpo `D` satisfying `IsTwoEquable` is a dcpo
in the induced order, and the Scott-closed-set lattices of `D` and `P` are isomorphic (by
restriction). -/
theorem isDcpo_and_areScottClosedIso (hD : IsDcpo D) (h : IsTwoEquable P) :
    IsDcpo P ∧ AreScottClosedIso D P := by
  refine ⟨isDcpo_subtype hD h.subDcpo, ?_⟩
  let e : {F : Set D // IsClosed[scottTop D] F} ≃ {F : Set P // IsClosed[scottTop P] F} :=
    { toFun := fun G ↦ ⟨{p : P | p.val ∈ G.val}, isClosed_scottTop_iff.2
        (scottClosed_restrict hD h.subDcpo (isClosed_scottTop_iff.1 G.property))⟩
      invFun := fun C ↦ ⟨hull P C.val, isClosed_scottTop_iff.2
        (scottClosed_hull h (isClosed_scottTop_iff.1 C.property))⟩
      left_inv := fun G ↦ Subtype.ext (hull_restrict h (isClosed_scottTop_iff.1 G.property))
      right_inv := fun C ↦ Subtype.ext (restrict_hull (isClosed_scottTop_iff.1 C.property)) }
  refine ⟨e, fun F₁ F₂ ↦ ⟨fun h12 p hp ↦ h12 hp, fun h12 x hx ↦ ?_⟩⟩
  have hx' : x ∈ hull P (e F₁).val := by
    rw [show hull P (e F₁).val = F₁.val from congrArg Subtype.val (e.left_inv F₁)]; exact hx
  have : hull P (e F₁).val ⊆ hull P (e F₂).val := fun y hy p hp hpy ↦ h12 (hy p hp hpy)
  have h2 := this hx'
  rwa [show hull P (e F₂).val = F₂.val from congrArg Subtype.val (e.left_inv F₂)] at h2

/-- A poset with a greatest element is not order-isomorphic to a poset without one. -/
theorem not_arePosetIso_of_top {Q : Type} [PartialOrder Q] {t : D} (ht : ∀ x, x ≤ t)
    (hQ : ∀ q : Q, ∃ q' : Q, ¬ q' ≤ q) : ¬ ArePosetIso D Q := by
  rintro ⟨e, he⟩
  obtain ⟨q', hq'⟩ := hQ (e t)
  apply hq'
  have := (he (e.symm q') t).1 (ht _)
  rwa [Equiv.apply_symm_apply] at this

end TopologyByExample.OpenProblems.Solutions.CSigma
