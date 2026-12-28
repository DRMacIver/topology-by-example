/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
public import TopologyByExample.OpenProblems.Resolved.MotionFrame
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Algebra.Group.Subgroup.Map
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite
import Mathlib.Tactic

/-!
# Almost disjoint systems with motions

Let `G` be the union of finite groups `Gₙ` with retractions which acts on the set `X` with many
stabilisers and motions. We consider systems of almost disjoint infinite subsets of `X` which are
invariant under `G` such that any two points outside a small set can be interchanged by an element
of `G` that fixes the points of the small set. Here a set is small if it is the union of finitely
many points and finitely many members of the system.

A finite approximation to a new member `D` consists of a small set `Z`, the finite set
`E = D ∩ Z`, and a finite subgroup `H ≤ Gₙ` that fixes the points of `D`. We show that for every
permutation `h` of `X` which is not given by an element of `G` there is an approximation `c`
such that for all `g ∈ G` every approximation that extends `c` can be extended to one which makes
sure that `h(D) ≠ g(D)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {G X : Type} [Group G] [MulAction G X]

/-- The union of finitely many points and finitely many members of the family. -/
@[expose] public def Small (𝒟 : Set (Set X)) (C : Set X) : Prop :=
  ∃ (F : Set X) (𝓕 : Set (Set X)), F.Finite ∧ 𝓕.Finite ∧ 𝓕 ⊆ 𝒟 ∧ C = F ∪ ⋃₀ 𝓕

public theorem small_of_finite (𝒟 : Set (Set X)) {F : Set X} (hF : F.Finite) : Small 𝒟 F :=
  ⟨F, ∅, hF, finite_empty, empty_subset _, by simp⟩

public theorem small_of_mem {𝒟 : Set (Set X)} {D : Set X} (hD : D ∈ 𝒟) : Small 𝒟 D :=
  ⟨∅, {D}, finite_empty, finite_singleton D, singleton_subset_iff.2 hD, by simp⟩

public theorem Small.union {𝒟 : Set (Set X)} {C C' : Set X} (h : Small 𝒟 C) (h' : Small 𝒟 C') :
    Small 𝒟 (C ∪ C') := by
  obtain ⟨F, 𝓕, h1, h2, h3, rfl⟩ := h
  obtain ⟨F', 𝓕', h4, h5, h6, rfl⟩ := h'
  exact ⟨F ∪ F', 𝓕 ∪ 𝓕', h1.union h4, h2.union h5, union_subset h3 h6, by
    rw [sUnion_union, union_union_union_comm]⟩

/-- An invariant almost disjoint family of infinite sets with motions outside the small sets. -/
public structure System (Φ : Frame G X) (𝒟 : Set (Set X)) : Prop where
  inv : ∀ g : G, ∀ D ∈ 𝒟, g • D ∈ 𝒟
  inf : ∀ D ∈ 𝒟, D.Infinite
  ad : ∀ D ∈ 𝒟, ∀ D' ∈ 𝒟, D ≠ D' → (D ∩ D').Finite
  move : ∀ C, Small 𝒟 C → ∀ a ∉ C, ∀ b ∉ C, ∀ n,
    ∃ t, Φ.ret n t = 1 ∧ (∀ x ∈ C, t • x = x) ∧ t • a = b
  co : ∀ C, Small 𝒟 C → ∃ a ∉ C, ∃ b ∉ C, a ≠ b

variable {Φ : Frame G X} {𝒟 : Set (Set X)}

/-- Every subgroup of a finite subgroup is the stabiliser of a point outside a small set. -/
public theorem System.rich (h𝒟 : System Φ 𝒟) {C : Set X} (hC : Small 𝒟 C) {n : ℕ} {H : Subgroup G}
    (hH : H ≤ Φ.lev n) : ∃ y ∉ C, ∀ g ∈ Φ.lev n, g • y = y ↔ g ∈ H := by
  obtain ⟨a, ha, b, hb, hab⟩ := h𝒟.co C hC
  obtain ⟨t, htn, htC, hta⟩ := h𝒟.move C hC a ha b hb n
  obtain ⟨m, hm⟩ := Φ.exh t
  have h1 := Φ.mono (le_max_left n m)
  obtain ⟨y, -, hy⟩ := Φ.rich (max n m) H (hH.trans h1) ∅ finite_empty
  refine ⟨y, fun hyC ↦ ?_, fun g hg ↦ hy g (h1 hg)⟩
  have h2 : t ∈ H := (hy t (Φ.mono (le_max_right n m) hm)).1 (htC y hyC)
  have h3 : t = 1 := (Φ.ret_eq n t (hH h2)).symm.trans htn
  exact hab (by rw [← hta, h3, one_smul])

/-- A finite approximation to a new member of the system. -/
public structure Cond (Φ : Frame G X) (𝒟 : Set (Set X)) where
  /-- The small set on which the new member is known. -/
  Z : Set X
  /-- The known part of the new member. -/
  E : Set X
  /-- A group that fixes the points of the new member. -/
  H : Subgroup G
  /-- The index of a finite group that contains `H`. -/
  n : ℕ
  small : Small 𝒟 Z
  fin : E.Finite
  sub : E ⊆ Z
  le : H ≤ Φ.lev n
  fix : ∀ g ∈ H, ∀ x ∈ E, g • x = x

/-- The approximation `d` extends `c`. -/
public structure Ext (c d : Cond Φ 𝒟) : Prop where
  Z : c.Z ⊆ d.Z
  E : d.E ∩ c.Z = c.E
  H : c.H ≤ d.H
  n : c.n ≤ d.n
  ret : ∀ g ∈ d.H, Φ.ret c.n g ∈ c.H
  fresh : ∀ y ∈ d.E, y ∉ c.E → ∀ g ∈ Φ.lev c.n, g • y ∈ d.E → g ∈ c.H

public theorem Ext.sub {c d : Cond Φ 𝒟} (h : Ext c d) : c.E ⊆ d.E := h.E ▸ inter_subset_left

public theorem Ext.notMem {c d : Cond Φ 𝒟} (h : Ext c d) {x : X} (hx : x ∈ c.Z) (hx' : x ∉ c.E) :
    x ∉ d.E := fun h1 ↦ hx' (h.E ▸ ⟨h1, hx⟩)

theorem Cond.ret_mem (c : Cond Φ 𝒟) {g : G} (hg : g ∈ c.H) {m : ℕ} (hm : c.n ≤ m) :
    Φ.ret m g = g := Φ.ret_eq m g (Φ.mono hm (c.le hg))

public theorem Ext.refl (c : Cond Φ 𝒟) : Ext c c where
  Z := subset_rfl
  E := inter_eq_left.2 c.sub
  H := le_rfl
  n := le_rfl
  ret _ hg := (c.ret_mem hg le_rfl).symm ▸ hg
  fresh _ hy hy' := absurd hy hy'

public theorem Ext.trans {c d e : Cond Φ 𝒟} (h : Ext c d) (h' : Ext d e) : Ext c e where
  Z := h.Z.trans h'.Z
  E := by rw [← h.E, ← h'.E, inter_assoc, inter_eq_right.2 h.Z]
  H := h.H.trans h'.H
  n := h.n.trans h'.n
  ret g hg := Φ.ret_ret c.n d.n h.n g ▸ h.ret _ (h'.ret g hg)
  fresh := by
    have key (g : G) (hg : g ∈ Φ.lev c.n) (hg' : g ∈ d.H) : g ∈ c.H :=
      Φ.ret_eq c.n g hg ▸ h.ret g hg'
    intro y hy hyc g hg hgy
    by_cases h1 : y ∈ d.E
    · by_cases h2 : g • y ∈ d.E
      · exact h.fresh y h1 hyc g hg h2
      · have h3 := h'.fresh _ hgy h2 g⁻¹ (Φ.mono h.n (inv_mem hg)) (by rwa [inv_smul_smul])
        exact key g hg (inv_mem_iff.1 h3)
    · exact key g hg (h'.fresh y hy h1 g (Φ.mono h.n hg) hgy)

/-- More of the complement of the new member is known. -/
@[expose] public def Cond.widen (c : Cond Φ 𝒟) {C : Set X} (hC : Small 𝒟 C) : Cond Φ 𝒟 :=
  { c with Z := c.Z ∪ C, small := c.small.union hC, sub := c.sub.trans subset_union_left }

public theorem Cond.ext_widen (c : Cond Φ 𝒟) {C : Set X} (hC : Small 𝒟 C) : Ext c (c.widen hC) :=
  { Ext.refl c with Z := subset_union_left }

/-- The index is increased. -/
@[expose] public def Cond.lift (c : Cond Φ 𝒟) {m : ℕ} (hm : c.n ≤ m) : Cond Φ 𝒟 :=
  { c with n := m, le := c.le.trans (Φ.mono hm) }

public theorem Cond.ext_lift (c : Cond Φ 𝒟) {m : ℕ} (hm : c.n ≤ m) : Ext c (c.lift hm) :=
  { Ext.refl c with n := hm }

/-- A point is added to the new member. -/
@[expose] public def Cond.add (c : Cond Φ 𝒟) (y : X) (hy : ∀ g ∈ c.H, g • y = y) : Cond Φ 𝒟 where
  Z := c.Z ∪ {y}
  E := c.E ∪ {y}
  H := c.H
  n := c.n
  small := c.small.union (small_of_finite 𝒟 (finite_singleton y))
  fin := c.fin.union (finite_singleton y)
  sub := union_subset_union_left _ c.sub
  le := c.le
  fix := by
    rintro g hg x (hx | rfl)
    · exact c.fix g hg x hx
    · exact hy g hg

/-- The images of the known part of the new member under the finite group. -/
@[expose] public def Cond.orbit (c : Cond Φ 𝒟) : Set X := (Φ.lev c.n : Set G) • c.E

public theorem Cond.finite_orbit (c : Cond Φ 𝒟) : c.orbit.Finite := (Φ.fin c.n).smul c.fin

public theorem Cond.ext_add (c : Cond Φ 𝒟) {y : X} (hyZ : y ∉ c.Z) (hyo : y ∉ c.orbit)
    (hy : ∀ g ∈ Φ.lev c.n, g • y = y ↔ g ∈ c.H) :
    Ext c (c.add y fun g hg ↦ (hy g (c.le hg)).2 hg) where
  Z := subset_union_left
  E := by
    change (c.E ∪ {y}) ∩ c.Z = c.E
    rw [union_inter_distrib_right, inter_eq_left.2 c.sub, singleton_inter_eq_empty.2 hyZ,
      union_empty]
  H := le_rfl
  n := le_rfl
  ret g hg := (c.ret_mem hg le_rfl).symm ▸ hg
  fresh := by
    rintro z (hz | rfl) hzc g hg (h | h)
    · exact absurd hz hzc
    · exact absurd hz hzc
    · refine absurd ⟨g⁻¹, inv_mem hg, _, h, ?_⟩ hyo
      exact inv_smul_smul g z
    · exact (hy g hg).1 h

/-! ### Approximations which make sure that the images are different -/

/-- The approximation makes sure that `h` and `g` map the new member onto different sets. -/
@[expose] public def Refutes (h : Equiv.Perm X) (c : Cond Φ 𝒟) (g : G) : Prop :=
  ∃ y ∈ c.E, ∃ z ∈ c.Z, z ∉ c.E ∧ g • z = h y

/-- No extension makes sure that `h` and `g` map the new member onto different sets. -/
def Cap (h : Equiv.Perm X) (c : Cond Φ 𝒟) (g : G) : Prop := ∀ d, Ext c d → ¬Refutes h d g

variable {h : Equiv.Perm X}

theorem Cap.ext {c d : Cond Φ 𝒟} {g : G} (hc : Cap h c g) (hd : Ext c d) : Cap h d g :=
  fun e he ↦ hc e (hd.trans he)

theorem Cap.mem {c : Cond Φ 𝒟} {g : G} (hc : Cap h c g) {y z : X} (hy : y ∈ c.E)
    (hz : g • z = h y) : z ∈ c.E := by
  by_contra h1
  exact hc _ (c.ext_widen (small_of_finite 𝒟 (finite_singleton z)))
    ⟨y, hy, z, .inr rfl, h1, hz⟩

/-- If the approximation does not decide that the images are different, then `h` and `g` agree at
almost all points that can be added. -/
theorem Cap.agree {c : Cond Φ 𝒟} {g : G} (hc : Cap h c g) : ∃ F : Set X, F.Finite ∧
    ∀ y ∉ c.Z, y ∉ F → (∀ g ∈ Φ.lev c.n, g • y = y ↔ g ∈ c.H) → h y = g • y := by
  refine ⟨c.orbit ∪ h ⁻¹' (g • c.E), c.finite_orbit.union
    ((c.fin.smul_set).preimage h.injective.injOn), fun y hyZ hyF hy ↦ ?_⟩
  have h1 := (hc.ext (c.ext_add hyZ (fun h1 ↦ hyF (.inl h1)) hy)).mem (y := y)
    (z := g⁻¹ • h y) (.inr rfl) (smul_inv_smul g _)
  rcases h1 with h1 | h1
  · exact absurd (.inr (mem_smul_set_iff_inv_smul_mem.2 h1)) hyF
  · exact inv_smul_eq_iff.1 h1

/-- Two elements of this kind for approximations with the same group agree on the new member. -/
theorem Cap.unique (h𝒟 : System Φ 𝒟) {c d : Cond Φ 𝒟} (hH : c.H = d.H) (hn : c.n = d.n) {g k : G}
    (hc : Cap h c g) (hd : Cap h d k) : g⁻¹ * k ∈ c.H := by
  obtain ⟨m, hm⟩ := Φ.exh (g⁻¹ * k)
  have hcm := le_max_left c.n m
  have hdm : d.n ≤ max c.n m := hn.symm.trans_le hcm
  obtain ⟨F, hF, h1⟩ := (hc.ext (c.ext_lift hcm)).agree
  obtain ⟨F', hF', h2⟩ := (hd.ext (d.ext_lift hdm)).agree
  obtain ⟨y, hy, h3⟩ := h𝒟.rich ((c.small.union d.small).union (small_of_finite 𝒟
    (hF.union hF'))) (c.le.trans (Φ.mono hcm))
  have h4 := h1 y (fun h ↦ hy (.inl (.inl h))) (fun h ↦ hy (.inr (.inl h))) h3
  have h5 := h2 y (fun h ↦ hy (.inl (.inr h))) (fun h ↦ hy (.inr (.inr h))) (hH ▸ h3)
  refine (h3 _ (Φ.mono (le_max_right _ _) hm)).1 ?_
  rw [mul_smul, ← h5, h4, inv_smul_smul]

/-- The maps `h` and `u` agree at almost all points that are fixed by the group and are not
decided. -/
structure Strong (h : Equiv.Perm X) (c : Cond Φ 𝒟) (u : G) : Prop where
  cap : Cap h c u
  agree : ∃ F : Set X, F.Finite ∧ ∀ y ∉ c.Z, y ∉ F → (∀ g ∈ c.H, g • y = y) → h y = u • y

/-- Every approximation has an extension that does not decide that the images under `h` and some
element of the group are different. -/
def Bad (h : Equiv.Perm X) (Φ : Frame G X) (𝒟 : Set (Set X)) : Prop :=
  ∀ c : Cond Φ 𝒟, ∃ d, Ext c d ∧ ∃ g, Cap h d g

theorem Bad.exists_strong (h𝒟 : System Φ 𝒟) (hb : Bad h Φ 𝒟) (c : Cond Φ 𝒟) :
    ∃ d, Ext c d ∧ ∃ u, Strong h d u := by
  obtain ⟨d, hcd, u, hu⟩ := hb c
  refine ⟨d, hcd, u, hu, h ⁻¹' (u • d.E), d.fin.smul_set.preimage h.injective.injOn,
    fun y hyZ hyF hy ↦ ?_⟩
  by_contra hne
  let z := u⁻¹ • h y
  have hzy : z ≠ y := fun h1 ↦ hne (inv_smul_eq_iff.1 h1)
  have hzE : z ∉ d.E := fun h1 ↦ hyF (mem_smul_set_iff_inv_smul_mem.2 h1)
  let e := (d.add y hy).widen (small_of_finite 𝒟 (finite_singleton z))
  obtain ⟨e', hee', g, hg⟩ := hb e
  have hy' : y ∈ e'.E := hee'.sub (.inr rfl)
  let d' : Cond Φ 𝒟 :=
    { e' with
      E := e'.E \ {y}
      fin := e'.fin.sdiff
      sub := sdiff_subset.trans e'.sub
      fix := fun g hg x hx ↦ e'.fix g hg x hx.1 }
  have hdd' : Ext d d' :=
    { Z := (subset_union_left.trans subset_union_left).trans hee'.Z
      E := by
        ext x
        constructor
        · rintro ⟨⟨h1, h2⟩, h3⟩
          rcases (hee'.E ▸ ⟨h1, .inl (.inl h3)⟩ : x ∈ e.E) with h4 | h4
          · exact h4
          · exact absurd h4 h2
        · exact fun h1 ↦ ⟨⟨hee'.sub (.inl h1), fun h2 ↦ hyZ (h2 ▸ d.sub h1)⟩, d.sub h1⟩
      H := hee'.H
      n := hee'.n
      ret := hee'.ret
      fresh := fun x hx hxd k hk hkx ↦ hee'.fresh x hx.1 (fun h1 ↦ h1.elim hxd hx.2) k hk hkx.1 }
  have h1 : g⁻¹ * u ∈ e'.H := hg.unique h𝒟 (c := e') (d := d') rfl rfl (hu.ext hdd')
  have h2 : (g⁻¹ * u) • z ∈ e'.E := hg.mem hy' (by
    rw [mul_smul, smul_inv_smul, smul_inv_smul])
  have h3 : z ∈ e'.E := by
    have h4 := e'.fix _ (inv_mem h1) _ h2
    rw [inv_smul_smul] at h4
    rwa [h4]
  have h4 : z ∈ e.E := hee'.E ▸ ⟨h3, .inr rfl⟩
  exact h4.elim hzE hzy

/-- Two such approximations are compared, where the group of the second one is killed by the
retraction to a finite group that contains the data of the first one. -/
theorem Strong.compare (h𝒟 : System Φ 𝒟) {c d : Cond Φ 𝒟} {u v : G} (hc : Strong h c u)
    (hd : Strong h d v) {m : ℕ} (hm : c.n ≤ m) (hu : u ∈ Φ.lev m) (hdm : ∀ g ∈ d.H, Φ.ret m g = 1) :
    u⁻¹ * Φ.ret m v ∈ c.H := by
  obtain ⟨k, hk⟩ := Φ.exh (u⁻¹ * v)
  let n := max k (max c.n d.n)
  have hS : c.H ⊔ d.H ≤ Φ.lev n := sup_le
    (c.le.trans (Φ.mono ((le_max_left _ _).trans (le_max_right _ _))))
    (d.le.trans (Φ.mono ((le_max_right _ _).trans (le_max_right _ _))))
  obtain ⟨F, hF, h1⟩ := hc.agree
  obtain ⟨F', hF', h2⟩ := hd.agree
  obtain ⟨y, hy, h3⟩ := h𝒟.rich ((c.small.union d.small).union (small_of_finite 𝒟
    (hF.union hF'))) hS
  have h4 := h1 y (fun h ↦ hy (.inl (.inl h))) (fun h ↦ hy (.inr (.inl h))) fun g hg ↦
    (h3 g (hS (Subgroup.mem_sup_left hg))).2 (Subgroup.mem_sup_left hg)
  have h5 := h2 y (fun h ↦ hy (.inl (.inr h))) (fun h ↦ hy (.inr (.inr h))) fun g hg ↦
    (h3 g (hS (Subgroup.mem_sup_right hg))).2 (Subgroup.mem_sup_right hg)
  have h6 : u⁻¹ * v ∈ c.H ⊔ d.H := (h3 _ (Φ.mono (le_max_left _ _) hk)).1 (by
    rw [mul_smul, ← h5, h4, inv_smul_smul])
  have h7 : c.H ⊔ d.H ≤ c.H.comap (Φ.ret m) := by
    refine sup_le (fun g hg ↦ ?_) fun g hg ↦ ?_
    · rwa [Subgroup.mem_comap, c.ret_mem hg hm]
    · rw [Subgroup.mem_comap, hdm g hg]
      exact c.H.one_mem
  have h8 : Φ.ret m (u⁻¹ * v) ∈ c.H := h7 h6
  rwa [map_mul, map_inv, Φ.ret_eq m u hu] at h8

/-- The approximation without information. -/
public def Cond.start (Φ : Frame G X) (𝒟 : Set (Set X)) (m : ℕ) : Cond Φ 𝒟 where
  Z := ∅
  E := ∅
  H := ⊥
  n := m
  small := small_of_finite 𝒟 finite_empty
  fin := finite_empty
  sub := subset_rfl
  le := bot_le
  fix := fun _ _ x hx ↦ absurd hx (notMem_empty x)

/-- For a permutation that is not given by an element of the group there is an approximation such
that all its extensions can be extended to make sure that the images are different. -/
public theorem exists_start (h𝒟 : System Φ 𝒟) (hh : ∀ g : G, ∃ p, h p ≠ g • p) :
    ∃ c : Cond Φ 𝒟, ∀ d, Ext c d → ∀ g, ∃ e, Ext d e ∧ Refutes h e g := by
  by_contra! hno
  have hb : Bad h Φ 𝒟 := fun c ↦ by
    obtain ⟨d, hcd, g, hg⟩ := hno c
    exact ⟨d, hcd, g, hg⟩
  choose d hd u hu using fun m ↦ hb.exists_strong h𝒟 (Cond.start Φ 𝒟 m)
  have hdm (m : ℕ) (g : G) (hg : g ∈ (d m).H) : Φ.ret m g = 1 :=
    Subgroup.mem_bot.1 ((hd m).ret g hg)
  have key (c : Cond Φ 𝒟) (v : G) (hc : Strong h c v) :
      ∀ᶠ m in atTop, v⁻¹ * Φ.ret m (u m) ∈ c.H := by
    obtain ⟨k, hk⟩ := Φ.exh v
    filter_upwards [eventually_ge_atTop (max k c.n)] with m hm
    exact hc.compare h𝒟 (hu m) ((le_max_right _ _).trans hm)
      (Φ.mono ((le_max_left _ _).trans hm) hk) (hdm m)
  have hne (g : G) : ∀ᶠ m in atTop, Φ.ret m (u m) ≠ g := by
    obtain ⟨p, hp⟩ := hh g
    let q := g⁻¹ • h p
    have hqp : q ≠ p := fun h1 ↦ hp (inv_smul_eq_iff.1 h1)
    let c := ((Cond.start Φ 𝒟 0).add p fun g hg ↦ by
      rw [Subgroup.mem_bot.1 hg, one_smul]).widen (small_of_finite 𝒟 (finite_singleton q))
    obtain ⟨c', hcc', v, hv⟩ := hb.exists_strong h𝒟 c
    refine (key c' v hv).mono fun m hm hmg ↦ ?_
    rw [hmg] at hm
    have h1 : (v⁻¹ * g) • q ∈ c'.E := hv.cap.mem (hcc'.sub (.inr rfl)) (by
      rw [mul_smul, smul_inv_smul, smul_inv_smul])
    have h2 : q ∈ c'.E := by
      have h3 := c'.fix _ (inv_mem hm) _ h1
      rw [inv_smul_smul] at h3
      rwa [h3]
    have h3 : q ∈ c.E := hcc'.E ▸ ⟨h2, .inr rfl⟩
    exact h3.elim (notMem_empty q) hqp
  obtain ⟨c, -, v, hv⟩ := hb.exists_strong h𝒟 (Cond.start Φ 𝒟 0)
  have hfin : ((v * ·) '' (c.H : Set G)).Finite := ((Φ.fin c.n).subset c.le).image _
  obtain ⟨m, h1, h2⟩ := ((key c v hv).and ((hfin.eventually_all).2 fun g _ ↦ hne g)).exists
  exact h2 _ ⟨_, h1, mul_inv_cancel_left _ _⟩ rfl

end TopologyByExample.OpenProblems.Resolved.Motion
