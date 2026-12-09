/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakSelections.RayUniform

/-!
# Weak orderability from ray-local uniformity

Let `R` be a tournament on `X` (`Basic.lean`) whose closed rays `{y | R y x}` and `{y | R x y}`
are closed, and which is ray-locally uniform in both directions (`RayLU R` and `RayLU (flip R)`,
`RayUniform.lean`). Then `X` is weakly orderable (`isWeaklyOrderable_of_rayLU`).

This is Steps 1 and 2 of the Motooka–Yamauchi proof of the van Mill–Wattel theorem
(K. Motooka and T. Yamauchi, *Another proof of a theorem of van Mill and Wattel on weak
selections*, Colloq. Math. 152 (2018), Thm 3.1, as cited by Motooka, *Weak selections and
countable compactness*, Topology Proc. 53 (2019), Thm 2.5). The Colloquium Mathematicum paper
was not read. We read only the authors' announcement (in Japanese) in RIMS Kôkyûroku 2064
(2018), which carries out Steps 1 and 2 for locally uniform weak selections, states in its
Thm 4.4 that the same argument applies to selection-local uniformity, states Facts 3.1–3.5,
proves Facts 3.2, 3.3 and 3.5, and gives only a proof sketch for Fact 3.4. The proofs of
Fact 3.4 below (`not_le_of_mem_PU`, `le_of_mem_closure`) are a reconstruction from that sketch,
made for this file. The hypothesis of the source is local uniformity with respect to the
selection topology; the argument uses it only at the open rays, which is what `RayLU` states.

Fix a well-order `r` of `X`. By recursion along `r` we define closed sets `L x` and `U x`
(formula (3.1) of the source): with `E x` the set of `y` before `x` with `x ∈ U y`, and `F x` the
set of `y` before `x` with `x ∈ L y`,

* `L x = ((⋃ y ∈ E x, L y) ∪ {z | R z x}) \ ⋃ y ∈ F x, U y`,
* `U x = ((⋃ y ∈ F x, U y) ∪ {z | R x z}) \ ⋃ y ∈ E x, L y`.

The formula for `U` is the formula for `L` for the reversed tournament `flip R` with the roles
of `L` and `U` exchanged; every statement about `U` is obtained from the one about `L` this way.
By induction along `r`, `L x ∪ U x = X`, `L x ∩ U x = {x}`, and both sets are closed. Then
`x ≤ y :↔ x ∈ L y` is a linear order whose closed rays `L x` and `U x` are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X]

section Formula

variable (R r : X → X → Prop)

/-- The union of the sets `L y` over the points `y` before `x` with `x ∈ U y`. -/
def PL (L U : X → Set X) (x : X) : Set X := ⋃ y ∈ {y | r y x ∧ x ∈ U y}, L y

/-- The recursion formula for `L x`; the formula for `U x` is `Lf (flip R) r U L x`. -/
def Lf (L U : X → Set X) (x : X) : Set X := (PL r L U x ∪ {z | R z x}) \ PL r U L x

variable {R r}

omit [TopologicalSpace X] in
/-- Membership in `PL`. -/
theorem mem_PL {L U : X → Set X} {x z : X} :
    z ∈ PL r L U x ↔ ∃ y, r y x ∧ x ∈ U y ∧ z ∈ L y := by
  simp [PL, and_assoc]

omit [TopologicalSpace X] in
/-- `PL` at `x` only depends on the values before `x`. -/
theorem PL_congr {L U L' U' : X → Set X} {x : X} (hL : ∀ y, r y x → L y = L' y)
    (hU : ∀ y, r y x → U y = U' y) : PL r L U x = PL r L' U' x := by
  ext z
  simp only [mem_PL]
  constructor
  · rintro ⟨y, hy, h1, h2⟩
    exact ⟨y, hy, hU y hy ▸ h1, hL y hy ▸ h2⟩
  · rintro ⟨y, hy, h1, h2⟩
    exact ⟨y, hy, (hU y hy).symm ▸ h1, (hL y hy).symm ▸ h2⟩

omit [TopologicalSpace X] in
/-- The recursion formula at `x` only depends on the values before `x`. -/
theorem Lf_congr {L U L' U' : X → Set X} {x : X} (hL : ∀ y, r y x → L y = L' y)
    (hU : ∀ y, r y x → U y = U' y) : Lf R r L U x = Lf R r L' U' x := by
  simp only [Lf, PL_congr hL hU, PL_congr hU hL]

end Formula

section Stage

variable {R r : X → X → Prop}

/-- The invariants of a single point `y`: condition (1) of the source, the recursion equations
for `L y` and `U y`, and closedness. -/
structure Ok (R r : X → X → Prop) (L U : X → Set X) (y : X) : Prop where
  /-- `L y ∪ U y` is everything. -/
  cover : ∀ z, z ∈ L y ∨ z ∈ U y
  /-- `L y ∩ U y ⊆ {y}`. -/
  inter : ∀ z, z ∈ L y → z ∈ U y → z = y
  /-- `y ∈ L y`. -/
  memL : y ∈ L y
  /-- `y ∈ U y`. -/
  memU : y ∈ U y
  /-- The recursion equation for `L y`. -/
  eqL : L y = Lf R r L U y
  /-- The recursion equation for `U y`. -/
  eqU : U y = Lf (flip R) r U L y
  /-- `L y` is closed. -/
  closedL : IsClosed (L y)
  /-- `U y` is closed. -/
  closedU : IsClosed (U y)

/-- The invariants are symmetric under reversing `R` and exchanging `L` and `U`. -/
theorem Ok.swap {L U : X → Set X} {y : X} (h : Ok R r L U y) : Ok (flip R) r U L y :=
  ⟨fun z => (h.cover z).symm, fun z h1 h2 => h.inter z h2 h1, h.memU, h.memL, h.eqU, h.eqL,
    h.closedU, h.closedL⟩

/-- Outside `U y` means inside `L y` and different from `y`. -/
theorem Ok.compl_U {L U : X → Set X} {y : X} (h : Ok R r L U y) (z : X) :
    z ∉ U y ↔ z ∈ L y ∧ z ≠ y := by
  constructor
  · intro hz
    exact ⟨(h.cover z).resolve_right hz, fun e => hz (e ▸ h.memU)⟩
  · rintro ⟨hz, hne⟩ hzU
    exact hne (h.inter z hz hzU)

variable [IsWellOrder X r] {L U : X → Set X}

omit [IsWellOrder X r] in
/-- Condition (2) of the source, for a point `z` after `y`. -/
theorem D2 {y z w : X} (hyz : r y z) (hy : Ok R r L U y) (hz : Ok R r L U z) (hzy : z ∈ L y)
    (hw : w ∈ L z) : w ∈ L y ∧ w ≠ y := by
  rw [hz.eqL] at hw
  refine (hy.compl_U w).1 fun hwU => hw.2 ?_
  exact mem_PL.2 ⟨y, hyz, hzy, hwU⟩

/-- Nesting of the sets `L`: if `y ∈ L z` and `y ≠ z`, then `L y ⊆ L z \ {z}`. -/
theorem N1 {y z w : X} (hy : Ok R r L U y) (hz : Ok R r L U z) (hyz : y ∈ L z) (hne : y ≠ z)
    (hw : w ∈ L y) : w ∈ L z ∧ w ≠ z := by
  rcases trichotomous_of r y z with h | h | h
  · have hzU : z ∈ U y := by
      by_contra hzU
      have := D2 h hy hz ((hy.cover z).resolve_right hzU) hyz
      exact this.2 rfl
    have hD3 := fun w' (hw' : w' ∈ U z) => D2 (R := flip R) h hy.swap hz.swap hzU hw'
    refine (hz.compl_U w).1 fun hwU => ?_
    have := hD3 w hwU
    exact this.2 (hy.inter w hw this.1)
  · exact absurd h hne
  · exact D2 h hz hy hyz hw

/-- The sets `L y` (for `y` with `x ∈ U y`) and `U z` (for `z` with `x ∈ L z`) are disjoint
(Fact 3.2 (ii) of the source). -/
theorem disjoint_LU {x y z w : X} (hy : Ok R r L U y) (hz : Ok R r L U z) (hryx : r y x)
    (hxU : x ∈ U y) (hxL : x ∈ L z) (hwL : w ∈ L y) (hwU : w ∈ U z) : False := by
  have hne : y ≠ z := by
    rintro rfl
    have := hy.inter x hxL hxU
    subst this
    exact irrefl _ hryx
  rcases hz.cover y with h | h
  · have := N1 hy hz h hne hwL
    exact this.2 (hz.inter w this.1 hwU)
  · have := N1 (R := flip R) hy.swap hz.swap h hne hxU
    exact this.2 (hz.inter x hxL this.1)

/-- `PL` and its dual `PU` are disjoint. -/
theorem disjoint_PL {x w : X} (hbelow : ∀ y, r y x → Ok R r L U y) (h1 : w ∈ PL r L U x)
    (h2 : w ∈ PL r U L x) : False := by
  obtain ⟨y, hyx, hxU, hwL⟩ := mem_PL.1 h1
  obtain ⟨z, hzx, hxL, hwU⟩ := mem_PL.1 h2
  exact disjoint_LU (hbelow y hyx) (hbelow z hzx) hyx hxU hxL hwL hwU

/-- `x` itself lies outside `PL` (Fact 3.2 (iii) of the source). -/
theorem not_mem_PL {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) : x ∉ PL r L U x := by
  intro h
  obtain ⟨y, hyx, hxU, hxL⟩ := mem_PL.1 h
  have := (hbelow y hyx).inter x hxL hxU
  subst this
  exact irrefl _ hyx

/-- Condition (1) of the source at the new point `x`: covering. -/
theorem cover_step (hR : IsTourn R) {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) (w : X) :
    w ∈ Lf R r L U x ∨ w ∈ Lf (flip R) r U L x := by
  by_cases h1 : w ∈ PL r L U x
  · exact Or.inl ⟨Or.inl h1, fun h2 => disjoint_PL hbelow h1 h2⟩
  by_cases h2 : w ∈ PL r U L x
  · exact Or.inr ⟨Or.inl h2, h1⟩
  rcases hR.total w x with h | h
  · exact Or.inl ⟨Or.inr h, h2⟩
  · exact Or.inr ⟨Or.inr h, h1⟩

omit [TopologicalSpace X] [IsWellOrder X r] in
/-- Condition (1) of the source at the new point `x`: intersection. -/
theorem inter_step (hR : IsTourn R) {x w : X} (h1 : w ∈ Lf R r L U x)
    (h2 : w ∈ Lf (flip R) r U L x) : w = x := by
  rcases h1 with ⟨h1 | h1, h1'⟩
  · exact absurd h1 h2.2
  rcases h2 with ⟨h2 | h2, -⟩
  · exact absurd h2 h1'
  exact hR.antisymm _ _ h1 h2

/-- The new point `x` lies in the new set `L x`. -/
theorem self_mem_step (hR : IsTourn R) {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) :
    x ∈ Lf R r L U x :=
  ⟨Or.inr (hR.refl x), not_mem_PL (L := U) (U := L) fun y hy => (hbelow y hy).swap⟩

omit [IsWellOrder X r] in
/-- A point of `U z`, for `z` before `x` with `x ∈ L z`, other than `z` itself, lies in the
interior of `PU`. -/
theorem mem_interior_PU {x z a : X} (hz : Ok R r L U z) (hzx : r z x) (hxL : x ∈ L z)
    (haU : a ∈ U z) (hne : a ≠ z) : a ∈ interior (PL r U L x) := by
  refine mem_interior.2 ⟨(L z)ᶜ, fun w hw => ?_, hz.closedL.isOpen_compl, ?_⟩
  · exact mem_PL.2 ⟨z, hzx, hxL, (hz.cover w).resolve_left hw⟩
  · intro haL
    exact hne (hz.inter a haL haU)

/-- Fact 3.4 (i) of the source: a point of `PU` outside its interior is not below `x`. -/
theorem not_le_of_mem_PU (hR : IsTourn R) {x a : X} (hbelow : ∀ y, r y x → Ok R r L U y)
    (ha : a ∈ PL r U L x) (hint : a ∉ interior (PL r U L x)) : ¬ R a x := by
  obtain ⟨z, hzx, hxL, haU⟩ := mem_PL.1 ha
  have hz := hbelow z hzx
  have haz : a = z := by
    by_contra hne
    exact hint (mem_interior_PU hz hzx hxL haU hne)
  subst haz
  intro hax
  have hxa : R x a := by
    have hx := hxL
    rw [hz.eqL] at hx
    rcases hx with ⟨hx | hx, -⟩
    · exfalso
      obtain ⟨y, hya, haU', hxLy⟩ := mem_PL.1 hx
      have hyx : r y x := _root_.trans hya hzx
      have hne : a ≠ y := fun e => irrefl _ (e ▸ hya)
      exact hint (mem_interior_PU (hbelow y hyx) hyx hxLy haU' hne)
    · exact hx
  have := hR.antisymm _ _ hax hxa
  subst this
  exact irrefl _ hzx

/-- A point in the closure of `PL` which lies in some `U z` with `z` before `x` and `x ∈ L z`
equals `z`. -/
theorem eq_of_mem_closure {x z a : X} (hbelow : ∀ y, r y x → Ok R r L U y)
    (hcl : a ∈ closure (PL r L U x)) (hzx : r z x) (hxL : x ∈ L z) (haU : a ∈ U z) : a = z := by
  by_contra hne
  have hz := hbelow z hzx
  obtain ⟨w, hwU, hwP⟩ := mem_closure_iff.1 hcl (L z)ᶜ hz.closedL.isOpen_compl
    fun haL => hne (hz.inter a haL haU)
  exact disjoint_PL hbelow hwP (mem_PL.2 ⟨z, hzx, hxL, (hz.cover w).resolve_left hwU⟩)

/-- Fact 3.4 (ii) of the source: a point in the closure of `PL` but not in `PL` is below `x`. -/
theorem le_of_mem_closure (hR : IsTourn R) (hLU : RayLU R) {x a : X}
    (hbelow : ∀ y, r y x → Ok R r L U y) (hcl : a ∈ closure (PL r L U x))
    (ha : a ∉ PL r L U x) : R a x := by
  by_contra hax
  obtain ⟨hxa, hne⟩ := hR.not_iff.1 hax
  obtain ⟨V, hV, hVp⟩ := hLU x a hxa hne
  obtain ⟨z₀', hz₀'V, hz₀'P⟩ := mem_closure_iff_nhds.1 hcl V hV
  obtain ⟨y₁, hy₁x, hxU₁, hz₁⟩ := mem_PL.1 hz₀'P
  -- the `r`-least `y ∈ E x` with `V ∩ L y` nonempty
  set S : Set X := {y | (r y x ∧ x ∈ U y) ∧ (V ∩ L y).Nonempty}
  obtain ⟨y₀, ⟨⟨hy₀x, hxU₀⟩, z₀, hz₀V, hz₀L⟩, hmin⟩ :=
    (IsWellOrder.wf (r := r)).has_min S ⟨y₁, ⟨hy₁x, hxU₁⟩, z₀', hz₀'V, hz₁⟩
  have hy₀ := hbelow y₀ hy₀x
  -- `L y₀ ⊆ L y` whenever `y` is before `y₀` with `y₀ ∈ L y`
  have hsub : ∀ y, r y y₀ → y₀ ∈ L y → z₀ ∈ L y := fun y hy hy₀L =>
    (D2 hy (hbelow y (_root_.trans hy hy₀x)) hy₀ hy₀L hz₀L).1
  -- a `y` before `y₀` with `z₀ ∈ L y` cannot have `x ∈ U y`
  have hnotE : ∀ y, r y y₀ → z₀ ∈ L y → x ∈ U y → False := fun y hy hz hxU =>
    hmin y ⟨⟨_root_.trans hy hy₀x, hxU⟩, z₀, hz₀V, hz⟩ hy
  -- (α) `z₀` is below `y₀`
  have hα : R z₀ y₀ := by
    have h := hz₀L
    rw [hy₀.eqL] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨y, hyy₀, hy₀U, hz₀Ly⟩ := mem_PL.1 h
      have hy := hbelow y (_root_.trans hyy₀ hy₀x)
      have := D2 (R := flip R) hyy₀ hy.swap hy₀.swap hy₀U hxU₀
      exact hnotE y hyy₀ hz₀Ly this.1
    · exact h
  -- (β) `y₀` is below `x`
  have hβ : R y₀ x := by
    have h := hxU₀
    rw [hy₀.eqU] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨y, hyy₀, hy₀L, hxUy⟩ := mem_PL.1 h
      exact hnotE y hyy₀ (hsub y hyy₀ hy₀L) hxUy
    · exact h
  -- (γ) `a` is strictly below `y₀`
  have hγ : R a y₀ ∧ a ≠ y₀ := by
    rcases hVp y₀ hβ with h | h
    · exact absurd (hR.antisymm _ _ (h z₀ hz₀V).1 hα) (h z₀ hz₀V).2
    · exact h a (mem_of_mem_nhds hV)
  -- (δ) `a ∈ U y`, for some `y` before `y₀` with `y₀ ∈ L y`
  have haL₀ : a ∉ L y₀ := fun h => ha (mem_PL.2 ⟨y₀, hy₀x, hxU₀, h⟩)
  have haU₀ : a ∈ U y₀ := (hy₀.cover a).resolve_left haL₀
  have hδ : ∃ y, r y y₀ ∧ y₀ ∈ L y ∧ a ∈ U y := by
    have h := haU₀
    rw [hy₀.eqU] at h
    rcases h with ⟨h | h, -⟩
    · exact mem_PL.1 h
    · exact absurd (hR.antisymm _ _ hγ.1 h) hγ.2
  obtain ⟨y, hyy₀, hy₀L, haU⟩ := hδ
  have hyx : r y x := _root_.trans hyy₀ hy₀x
  -- (ε) `x ∈ L y`
  have hε : x ∈ L y := by
    rcases (hbelow y hyx).cover x with h | h
    · exact h
    · exact (hnotE y hyy₀ (hsub y hyy₀ hy₀L) h).elim
  -- (ζ) `a = y`
  have hζ := eq_of_mem_closure hbelow hcl hyx hε haU
  subst hζ
  -- (η) `y₀` is below `a`
  have hη : R y₀ a := by
    have h := hy₀L
    rw [(hbelow a hyx).eqL] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨z, hza, haUz, hy₀Lz⟩ := mem_PL.1 h
      have hzy₀ : r z y₀ := _root_.trans hza hyy₀
      have hzx : r z x := _root_.trans hzy₀ hy₀x
      have hxLz : x ∈ L z := by
        rcases (hbelow z hzx).cover x with h' | h'
        · exact h'
        · exact (hnotE z hzy₀ (hsub z hzy₀ hy₀Lz) h').elim
      have := eq_of_mem_closure hbelow hcl hzx hxLz haUz
      subst this
      exact irrefl _ hza
    · exact h
  exact hγ.2 (hR.antisymm _ _ hγ.1 hη)

/-- Fact 3.5 of the source: the new set `L x` is closed. -/
theorem isClosed_step (hR : IsTourn R) (hS : ∀ x, IsClosed {z | R z x}) (hLU : RayLU R) {x : X}
    (hbelow : ∀ y, r y x → Ok R r L U y) : IsClosed (Lf R r L U x) := by
  have heq : Lf R r L U x =
      (closure (PL r L U x) ∪ {z | R z x}) \ interior (PL r U L x) := by
    ext w
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨h1.imp_left (fun h => subset_closure h), fun h => h2 (interior_subset h)⟩
    · rintro ⟨h1, h2⟩
      have hnPU : w ∉ PL r U L x := by
        intro hw
        have hn := not_le_of_mem_PU hR hbelow hw h2
        have hcl : w ∈ closure (PL r L U x) := h1.resolve_right hn
        exact hn (le_of_mem_closure hR hLU hbelow hcl fun h => disjoint_PL hbelow h hw)
      refine ⟨?_, hnPU⟩
      by_cases hw : w ∈ PL r L U x
      · exact Or.inl hw
      · rcases h1 with h1 | h1
        · exact Or.inr (le_of_mem_closure hR hLU hbelow h1 hw)
        · exact Or.inr h1
  rw [heq]
  exact (isClosed_closure.union (hS x)).sdiff isOpen_interior

end Stage

section Construction

/-- The pair `(L x, U x)`, defined by well-founded recursion along `r`. -/
noncomputable def LU (R r : X → X → Prop) [IsWellOrder X r] :
    X → Set X × Set X :=
  (IsWellOrder.wf (r := r)).fix fun x IH =>
    letI := Classical.propDecidable
    (Lf R r (fun y => if h : r y x then (IH y h).1 else ∅)
        (fun y => if h : r y x then (IH y h).2 else ∅) x,
      Lf (flip R) r (fun y => if h : r y x then (IH y h).2 else ∅)
        (fun y => if h : r y x then (IH y h).1 else ∅) x)

/-- The recursively defined set `L x`. -/
noncomputable def Lset (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Set X := (LU R r x).1

/-- The recursively defined set `U x`. -/
noncomputable def Uset (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Set X := (LU R r x).2

omit [TopologicalSpace X] in
/-- The unfolding equation of the recursion. -/
theorem LU_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) : LU R r x =
    (Lf R r (Lset R r) (Uset R r) x, Lf (flip R) r (Uset R r) (Lset R r) x) := by
  rw [LU, WellFounded.fix_eq]
  have h1 : ∀ y, r y x → (letI := Classical.propDecidable
      if h : r y x then (LU R r y).1 else ∅) = Lset R r y := fun y hy => by
    simp [hy, Lset]
  have h2 : ∀ y, r y x → (letI := Classical.propDecidable
      if h : r y x then (LU R r y).2 else ∅) = Uset R r y := fun y hy => by
    simp [hy, Uset]
  exact Prod.ext (Lf_congr h1 h2) (Lf_congr h2 h1)

omit [TopologicalSpace X] in
/-- The recursion equation for `L x`. -/
theorem Lset_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Lset R r x = Lf R r (Lset R r) (Uset R r) x := by
  rw [Lset, LU_eq]

omit [TopologicalSpace X] in
/-- The recursion equation for `U x`. -/
theorem Uset_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Uset R r x = Lf (flip R) r (Uset R r) (Lset R r) x := by
  rw [Uset, LU_eq]

/-- Every point satisfies all the invariants. -/
theorem ok_all {R r : X → X → Prop} [IsWellOrder X r] (hR : IsTourn R)
    (hA : ∀ x, IsClosed {z | R x z}) (hB : ∀ x, IsClosed {z | R z x})
    (hLU : RayLU R) (hLU' : RayLU (flip R)) (x : X) : Ok R r (Lset R r) (Uset R r) x := by
  induction x using (IsWellOrder.wf (r := r)).induction with
  | _ x ih =>
    have hb' : ∀ y, r y x → Ok (flip R) r (Uset R r) (Lset R r) y := fun y hy => (ih y hy).swap
    refine ⟨fun w => ?_, fun w h1 h2 => ?_, ?_, ?_, Lset_eq R r x, Uset_eq R r x, ?_, ?_⟩
    · rw [Lset_eq, Uset_eq]; exact cover_step hR ih w
    · rw [Lset_eq] at h1; rw [Uset_eq] at h2; exact inter_step hR h1 h2
    · rw [Lset_eq]; exact self_mem_step hR ih
    · rw [Uset_eq]; exact self_mem_step hR.flip hb'
    · rw [Lset_eq]; exact isClosed_step hR hB hLU ih
    · rw [Uset_eq]; exact isClosed_step hR.flip hA hLU' hb'

end Construction

/-- **Motooka–Yamauchi.** A tournament with closed closed rays which is ray-locally uniform in
both directions makes the space weakly orderable. -/
theorem isWeaklyOrderable_of_rayLU {R : X → X → Prop} (hR : IsTourn R)
    (hA : ∀ x, IsClosed {z | R x z}) (hB : ∀ x, IsClosed {z | R z x}) (hLU : RayLU R)
    (hLU' : RayLU (flip R)) : TopologyByExample.OpenProblems.IsWeaklyOrderable X := by
  classical
  let r : X → X → Prop := WellOrderingRel
  have hok := ok_all (r := r) hR hA hB hLU hLU'
  set L := Lset R r
  set U := Uset R r
  have hnest : ∀ y z w, y ∈ L z → w ∈ L y → w ∈ L z := fun y z w hyz hw => by
    by_cases hne : y = z
    · exact hne ▸ hw
    · exact (N1 (hok y) (hok z) hyz hne hw).1
  have hanti : ∀ y z, y ∈ L z → z ∈ L y → y = z := fun y z h1 h2 => by
    by_contra hne
    exact (N1 (hok y) (hok z) h1 hne h2).2 rfl
  have htotal : ∀ y z, y ∈ L z ∨ z ∈ L y := fun y z => by
    by_cases h : y ∈ L z
    · exact Or.inl h
    · right
      have hyU : y ∈ U z := ((hok z).cover y).resolve_left h
      have hne : y ≠ z := fun e => h (e ▸ (hok z).memL)
      by_contra hz
      have := N1 (R := flip R) (hok y).swap (hok z).swap hyU hne
        (((hok y).cover z).resolve_left hz)
      exact this.2 rfl
  let o : LinearOrder X :=
    { le := fun y z => y ∈ L z
      le_refl := fun y => (hok y).memL
      le_trans := fun y z w h1 h2 => hnest z w y h2 h1
      le_antisymm := hanti
      le_total := htotal
      toDecidableLE := Classical.decRel _ }
  refine ⟨o, fun a => ⟨?_, ?_⟩⟩
  · have : {y | o.lt y a} = (U a)ᶜ := by
      ext y
      change (y ∈ L a ∧ a ∉ L y) ↔ y ∉ U a
      rw [(hok a).compl_U]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨h1, fun e => h2 (e ▸ (hok y).memL)⟩
      · rintro ⟨h1, h2⟩
        exact ⟨h1, fun h => h2 (hanti y a h1 h)⟩
    rw [this]
    exact (hok a).closedU.isOpen_compl
  · have : {y | o.lt a y} = (L a)ᶜ := by
      ext y
      change (a ∈ L y ∧ y ∉ L a) ↔ y ∉ L a
      exact ⟨fun h => h.2, fun h => ⟨(htotal a y).resolve_right h, h⟩⟩
    rw [this]
    exact (hok a).closedL.isOpen_compl

end TopologyByExample.OpenProblems.Solutions.WeakSelections
