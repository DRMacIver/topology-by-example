/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Normal

/-!
# Normal conditions of an iteration with tower forcings at some stages

A finite support iteration of length `ω₂` uses the tower forcing of `TowerAutomorphisms` at the
stages in a set `T` and any other forcings at the remaining stages, which we call *free*. Before
each nonzero free stage there is a last stage in `T`. Promises have levels in `T`. A condition is
*normal* if its stems and promises are as in `TowerAutomorphisms`, and with each nonzero free
coordinate its support contains the last stage of `T` before it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

/-- A coding of stems and finite sets of promises, and the set of stages with a tower forcing. -/
structure Code extends Tower.Code.{u} where
  /-- The stages with a tower forcing. -/
  T : ZFSet.{u}

/-- The stage `θ` is the last stage with a tower forcing before `δ`. -/
def Code.Prev (D : Code.{u}) (δ θ : ZFSet.{u}) : Prop :=
  θ ∈ D.T ∧ θ ∈ δ ∧ ∀ ζ ∈ D.T, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ

/-- For promises of a level before `γ` the names use only conditions of the stage `γ`. -/
def Code.Closed (D : Code.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] (γ : ZFSet.{u}) : Prop :=
  ∀ L ∈ D.X, ∀ ζ ∈ γ, ∀ ν, ZFSet.pair ζ ν ∈ L → ∀ i t, ZFSet.pair i t ∈ ν → t ∈ fsDomain N γ

/-- The coding has the properties needed for the iteration over the model `N`. -/
structure Code.Ok (D : Code.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Prop where
  S_mem : D.S ∈ N
  E_mem : D.E ∈ N
  X_mem : D.X ∈ N
  T_mem : D.T ∈ N
  T_sub : D.T ⊆ aleph2In N
  sub : ∀ β a x, ZFSet.pair β (ZFSet.pair a x) ∈ D.E → x ∈ ZFSet.sUnion D.X
  stem : ∀ β ∈ aleph2In N, ∀ a ∈ aleph1In N, ∃ k, IsStem k (D.st β a)
  prom : ∀ β ∈ aleph2In N, ∀ a ∈ aleph1In N, D.pr β a ∈ D.X ∧ low (D.pr β a) β = D.pr β a
  surj : ∀ β ∈ aleph2In N, ∀ k f, IsStem k f → ∀ L ∈ D.X, low L β = L →
    ∃ a ∈ aleph1In N, D.st β a = f ∧ D.pr β a = L
  zero : ∀ β ∈ aleph2In N, (∀ i j, ¬ D.st β ∅ i j) ∧ D.pr β ∅ = ∅
  finite : ∀ L ∈ D.X, {x | x ∈ L}.Finite
  name : ∀ L ∈ D.X, ∀ x ∈ L, ∃ ζ ∈ D.T, ∃ ν, x = ZFSet.pair ζ ν ∧
    ∀ i t, ZFSet.pair i t ∈ ν → t ∈ fsDomain N (aleph2In N)
  closed : ∀ γ ∈ D.T, D.Closed N γ
  empty : ∅ ∈ D.X
  union : ∀ L ∈ D.X, ∀ L' ∈ D.X, L ∪ L' ∈ D.X
  low : ∀ L ∈ D.X, ∀ γ ∈ insert (aleph2In N) (aleph2In N), low L γ ∈ D.X
  prev : ∀ δ ∈ aleph2In N, δ ∉ D.T → δ ≠ ∅ → ∃ θ, D.Prev δ θ

/-- The levels of promises are stages with a tower forcing. -/
theorem Code.Ok.level {D : Code.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] (ok : D.Ok N) :
    ∀ L ∈ D.X, ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ D.T := fun L hL _ _ hx ↦
  let ⟨_, h, _, he, _⟩ := ok.name L hL _ hx
  (ZFSet.pair_inj.mp he).1 ▸ h

/-- The names of all promises use only conditions of the iteration. -/
theorem Code.Ok.closed_top {D : Code.{u}} {N : Set ZFSet.{u}} [TransitiveModel N] (ok : D.Ok N) :
    D.Closed N (aleph2In N) := fun L hL _ _ _ hx ↦
  let ⟨_, _, _, he, h⟩ := ok.name L hL _ hx
  (ZFSet.pair_inj.mp he).2 ▸ h

theorem Code.closed_empty (D : Code.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] :
    D.Closed N ∅ := fun _ _ _ hζ ↦ (ZFSet.notMem_empty _ hζ).elim

/-- There is at most one last stage with a tower forcing before a given stage. -/
theorem Code.Prev.unique {D : Code.{u}} {δ θ θ' : ZFSet.{u}} (h : D.Prev δ θ) (h' : D.Prev δ θ') :
    θ = θ' := by
  rcases h.2.2 θ' h'.1 h'.2.1 with h1 | h1
  · rcases h'.2.2 θ h.1 h.2.1 with h2 | h2
    exacts [(ZFSet.mem_asymm h1 h2).elim, h2]
  · exact h1.symm

/-- Between two stages with a tower forcing there is a next one after the first. -/
theorem Code.exists_next {D : Code.{u}} {ζ ζ' : ZFSet.{u}} (hζ : ζ ∈ D.T) (hζ' : ζ' ∈ D.T)
    (ho : ζ'.IsOrdinal) (h : ζ ∈ ζ') :
    ∃ γ ∈ D.T, D.Prev γ ζ ∧ γ ∈ insert ζ' ζ' ∧ γ ⊆ ζ' := by
  let S := ZFSet.sep (fun x ↦ ζ ∈ x ∧ x ∈ D.T) (insert ζ' ζ')
  obtain ⟨γ, hγ, hmin⟩ := ZFSet.regularity S fun h0 ↦
    ZFSet.notMem_empty ζ' (h0 ▸ ZFSet.mem_sep.mpr ⟨ZFSet.mem_insert _ _, h, hζ'⟩)
  obtain ⟨h1, h2, h3⟩ := ZFSet.mem_sep.mp hγ
  have hs : γ ⊆ ζ' := by
    rcases ZFSet.mem_insert_iff.mp h1 with rfl | h1
    exacts [fun _ h ↦ h, ho.isTransitive _ h1]
  have hγo : γ.IsOrdinal := by
    rcases ZFSet.mem_insert_iff.mp h1 with rfl | h1
    exacts [ho, ho.mem h1]
  refine ⟨γ, h3, ⟨hζ, h2, fun ξ hξ hξγ ↦ ?_⟩, h1, hs⟩
  rcases (hγo.mem hξγ).mem_trichotomous (hγo.mem h2) with h' | h' | h'
  · exact .inl h'
  · exact .inr h'
  · exact (ZFSet.notMem_empty ξ (hmin ▸ ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr
      ⟨ZFSet.mem_insert_of_mem _ (hs hξγ), h', hξ⟩, hξγ⟩)).elim

/-- All stems of `p` have height `n`, all levels of promises in `L` are in the support of `p`, and
the promises of `p` at each coordinate in `D.T` are the members of `L` with smaller level. With each
nonzero free coordinate the support contains the last stage of `D.T` before it. -/
structure NormalAt (D : Code.{u}) (n : ℕ) (L p : ZFSet.{u}) : Prop where
  mem : L ∈ D.X
  level : ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ dom p
  stem : ∀ γ ∈ dom p, γ ∈ D.T → IsStem n (D.st γ (apply p γ))
  prom : ∀ γ ∈ dom p, γ ∈ D.T → D.pr γ (apply p γ) = low L γ
  prev : ∀ δ ∈ dom p, δ ∉ D.T → δ ≠ ∅ → ∃ θ ∈ dom p, D.Prev δ θ

/-- The condition `p` is normal. -/
def Normal (D : Code.{u}) (p : ZFSet.{u}) : Prop := ∃ n L, NormalAt D n L p

/-- The permutation added at the stage `ζ`. It is the union of the stems of normal conditions. -/
def tow (D : Code.{u}) (K : Set ZFSet.{u}) (ζ : ZFSet.{u}) (i j : ℕ) : Prop :=
  ∃ p ∈ K, Normal D p ∧ ζ ∈ dom p ∧ D.st ζ (apply p ζ) i j

/-- From `k` on, the permutation of the stage `α` keeps the promises in `L`. -/
def Keeps (D : Code.{u}) (K : Set ZFSet.{u}) (α L : ZFSet.{u}) (k : ℕ) : Prop :=
  Cut (tow D K α) k ∧ ∀ ζ ν, ZFSet.pair ζ ν ∈ L → Follows k (tow D K α) (tow D K ζ) (ev K ν)

/-- The promises in `L` can be kept from `k` on by the permutation of some stage of
`D.T` before `β`. -/
def Coh (D : Code.{u}) (K : Set ZFSet.{u}) (β L : ZFSet.{u}) (k : ℕ) : Prop :=
  L = ∅ ∨ ∃ α ∈ β, α ∈ D.T ∧ Keeps D K α L k

/-- The code `a` is a condition of the stage `β`. -/
def Act (D : Code.{u}) (K : Set ZFSet.{u}) (β a : ZFSet.{u}) : Prop :=
  ∃ k, IsStem k (D.st β a) ∧ Coh D K β (D.pr β a) k

/-- The stem and the promises of `a` extend those of `b`, and the new part of the stem keeps the
promises of `b`. -/
def Ext (D : Code.{u}) (K : Set ZFSet.{u}) (β a b : ZFSet.{u}) : Prop :=
  ∃ k, IsStem k (D.st β b) ∧ (∀ i j, D.st β b i j → D.st β a i j) ∧ D.pr β b ⊆ D.pr β a ∧
    ∀ ζ ν, ZFSet.pair ζ ν ∈ D.pr β b → Follows k (D.st β a) (tow D K ζ) (ev K ν)

/-- The order of the stage `β`. Codes which are not conditions are equivalent to the weakest
condition, whose stem and set of promises are empty. -/
def Rel (D : Code.{u}) (K : Set ZFSet.{u}) (β a b : ZFSet.{u}) : Prop :=
  Act D K β b → Ext D K β a b ∧ (Act D K β a ∨ (∀ i j, ¬ D.st β b i j) ∧ D.pr β b = ∅)

variable {D : Code.{u}}

/-- The order of a stage is transitive. -/
theorem Rel.trans {K : Set ZFSet.{u}} {β a b c : ZFSet.{u}} {n : ℕ} (hs : IsStem n (D.st β a))
    (h : Rel D K β a b) (h' : Rel D K β b c) : Rel D K β a c := by
  intro hc
  obtain ⟨⟨k, hk, h1, h2, h3⟩, hb⟩ := h' hc
  by_cases ht : (∀ i j, ¬ D.st β c i j) ∧ D.pr β c = ∅
  · refine ⟨⟨k, hk, fun i j h ↦ (ht.1 i j h).elim, fun x hx ↦ ?_, fun ζ ν hx ↦ ?_⟩, .inr ht⟩
    all_goals exact (ZFSet.notMem_empty _ (ht.2 ▸ hx)).elim
  have hb := hb.resolve_right ht
  obtain ⟨⟨k', hk', h1', h2', h3'⟩, ha⟩ := h hb
  refine ⟨⟨k, hk, fun i j h ↦ h1' i j (h1 i j h), fun x hx ↦ h2' (h2 hx), fun ζ ν hx ↦
    (h3 ζ ν hx).trans (h3' ζ ν (h2 hx)) hk' h1' hs.toInj⟩, ?_⟩
  refine ha.imp_right fun ⟨h4, h5⟩ ↦ (ht ⟨fun i j h ↦ h4 i j (h1 i j h), ?_⟩).elim
  exact (ZFSet.eq_empty _).mpr fun x hx ↦ ZFSet.notMem_empty x (h5 ▸ h2 hx)

/-- The order of a stage is reflexive. -/
theorem Rel.refl (K : Set ZFSet.{u}) (β a : ZFSet.{u}) : Rel D K β a a := by
  refine fun h ↦ ⟨?_, .inl h⟩
  obtain ⟨k, hk, hc⟩ := h
  refine ⟨k, hk, fun _ _ h ↦ h, fun _ h ↦ h, fun ζ ν hx ↦ ?_⟩
  rcases hc with h0 | ⟨α, -, -, hα, hf⟩
  · exact (ZFSet.notMem_empty _ (h0 ▸ hx)).elim
  · exact hk.follows ((hf ζ ν hx).1 k le_rfl hα)

/-- The code `∅` is the weakest condition. -/
theorem Rel.top {K : Set ZFSet.{u}} {β a b : ZFSet.{u}} (h : ∀ i j, ¬ D.st β b i j)
    (h' : D.pr β b = ∅) : Rel D K β a b :=
  fun _ ↦ ⟨⟨0, isStem_zero h, fun i j h1 ↦ (h i j h1).elim,
    fun _ h1 ↦ (ZFSet.notMem_empty _ (h' ▸ h1)).elim,
    fun _ _ h1 ↦ (ZFSet.notMem_empty _ (h' ▸ h1)).elim⟩, .inr ⟨h, h'⟩⟩

/-- A normal condition restricts to a normal condition. -/
theorem NormalAt.restrict {n : ℕ} {L p γ : ZFSet.{u}} (h : NormalAt D n L p) (hp : IsFunction p)
    (hγ : ∀ ζ ∈ γ, ζ ⊆ γ) (hL : low L γ ∈ D.X) :
    NormalAt D n (low L γ) (Forcing.restrict p γ) := by
  have hd {ζ : ZFSet.{u}} : ζ ∈ dom (Forcing.restrict p γ) ↔ ζ ∈ dom p ∧ ζ ∈ γ := by
    rw [dom_restrict, ZFSet.mem_inter]
  refine ⟨hL, fun ζ ν hx ↦ ?_, fun ζ hζ hT ↦ ?_, fun ζ hζ hT ↦ ?_,
    fun δ hδ hT hn ↦ ?_⟩
  · have := pair_mem_low.mp hx
    exact hd.mpr ⟨h.level ζ ν this.1, this.2⟩
  · rw [apply_restrict hp (hd.mp hζ).1 (hd.mp hζ).2]
    exact h.stem ζ (hd.mp hζ).1 hT
  · rw [apply_restrict hp (hd.mp hζ).1 (hd.mp hζ).2, h.prom ζ (hd.mp hζ).1 hT,
      low_low (hγ ζ (hd.mp hζ).2)]
  · obtain ⟨θ, hθ, h'⟩ := h.prev δ (hd.mp hδ).1 hT hn
    exact ⟨θ, hd.mpr ⟨hθ, hγ δ (hd.mp hδ).2 h'.2.1⟩, h'⟩

end TopologyByExample.Forcing.MixedTower
