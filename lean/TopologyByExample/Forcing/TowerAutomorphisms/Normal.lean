/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.TowerAutomorphisms.Stems
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Normal conditions of an iteration of tower forcings

A finite support iteration of length `ω₂` adds a permutation of the natural numbers at each stage.
A condition of the stage `β` consists of a stem and of a finite set of promises. A promise is a pair
`(ζ, ν)` where `ζ < β` and `ν` is a name of a set of natural numbers for the iteration of length
`ζ + 1`. It says that the new permutation follows the permutation of the stage `ζ` on this set from
the height of the stem on.

The conditions of a stage are coded by the countable ordinals, with one coding in the ground model
for all stages. So a condition of the iteration determines its stems and its promises. A condition
is *normal* if all its stems have the same height and there is a finite set `L` of promises, with
all levels in the support, such that the promises at a coordinate are the members of `L` with
smaller level.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

/-- A coding of stems and finite sets of promises by countable ordinals, for all stages. -/
structure Code where
  /-- The triples of a stage, a code, and a pair of numbers in the stem. -/
  S : ZFSet.{u}
  /-- The triples of a stage, a code and a promise. -/
  E : ZFSet.{u}
  /-- The finite sets of promises. -/
  X : ZFSet.{u}

namespace Code

variable (D : Code.{u})

/-- The stem with code `a` at the stage `β`. -/
def st (β a : ZFSet.{u}) (i j : ℕ) : Prop :=
  ZFSet.pair β (ZFSet.pair a (ZFSet.pair (zfNat i) (zfNat j))) ∈ D.S

/-- The set of promises with code `a` at the stage `β`. -/
def pr (β a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ZFSet.pair β (ZFSet.pair a x) ∈ D.E) (ZFSet.sUnion D.X)

end Code

/-- The promises in `L` with level in `γ`. -/
def low (L γ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ ζ ∈ γ, ∃ ν, x = ZFSet.pair ζ ν) L

theorem pair_mem_low {L γ ζ ν : ZFSet.{u}} :
    ZFSet.pair ζ ν ∈ low L γ ↔ ZFSet.pair ζ ν ∈ L ∧ ζ ∈ γ := by
  refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ Iff.intro ?_ fun h ↦ ⟨ζ, h, ν, rfl⟩)
  rintro ⟨ζ', h, ν', he⟩
  exact (ZFSet.pair_inj.mp he).1 ▸ h

theorem low_subset {L γ : ZFSet.{u}} : low L γ ⊆ L := ZFSet.sep_subset

theorem low_low {L γ δ : ZFSet.{u}} (h : γ ⊆ δ) : low (low L δ) γ = low L γ := by
  ext x
  simp only [low, ZFSet.mem_sep]
  exact ⟨fun ⟨⟨h1, _⟩, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, ζ, hζ, h2⟩ ↦ ⟨⟨h1, ζ, h hζ, h2⟩, ζ, hζ, h2⟩⟩

theorem low_mono {L L' γ : ZFSet.{u}} (h : L ⊆ L') : low L γ ⊆ low L' γ := fun _ hx ↦
  ZFSet.mem_sep.mpr ⟨h (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2⟩

/-- The coding has the properties needed for the iteration over the model `N`. -/
structure Code.Ok (D : Code.{u}) (N : Set ZFSet.{u}) [TransitiveModel N] : Prop where
  S_mem : D.S ∈ N
  E_mem : D.E ∈ N
  X_mem : D.X ∈ N
  sub : ∀ β a x, ZFSet.pair β (ZFSet.pair a x) ∈ D.E → x ∈ ZFSet.sUnion D.X
  stem : ∀ β ∈ aleph2In N, ∀ a ∈ aleph1In N, ∃ k, IsStem k (D.st β a)
  prom : ∀ β ∈ aleph2In N, ∀ a ∈ aleph1In N, D.pr β a ∈ D.X ∧ low (D.pr β a) β = D.pr β a
  surj : ∀ β ∈ aleph2In N, ∀ k f, IsStem k f → ∀ L ∈ D.X, low L β = L →
    ∃ a ∈ aleph1In N, D.st β a = f ∧ D.pr β a = L
  zero : ∀ β ∈ aleph2In N, (∀ i j, ¬ D.st β ∅ i j) ∧ D.pr β ∅ = ∅
  finite : ∀ L ∈ D.X, {x | x ∈ L}.Finite
  name : ∀ L ∈ D.X, ∀ x ∈ L, ∃ ζ ∈ aleph2In N, ∃ ν, x = ZFSet.pair ζ ν ∧
    ∀ i t, ZFSet.pair i t ∈ ν → t ∈ fsDomain N (insert ζ ζ)
  empty : ∅ ∈ D.X
  union : ∀ L ∈ D.X, ∀ L' ∈ D.X, L ∪ L' ∈ D.X
  low : ∀ L ∈ D.X, ∀ γ ∈ insert (aleph2In N) (aleph2In N), low L γ ∈ D.X

/-- All stems of `p` have height `n`, all levels of promises in `L` are in the support of `p`, and
the promises of `p` at each coordinate are the members of `L` with smaller level. -/
structure NormalAt (D : Code.{u}) (n : ℕ) (L p : ZFSet.{u}) : Prop where
  mem : L ∈ D.X
  level : ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ dom p
  stem : ∀ γ ∈ dom p, IsStem n (D.st γ (apply p γ))
  prom : ∀ γ ∈ dom p, D.pr γ (apply p γ) = low L γ

/-- The condition `p` is normal. -/
def Normal (D : Code.{u}) (p : ZFSet.{u}) : Prop := ∃ n L, NormalAt D n L p

/-- The permutation added at the stage `ζ`. It is the union of the stems of normal conditions. -/
def tow (D : Code.{u}) (K : Set ZFSet.{u}) (ζ : ZFSet.{u}) (i j : ℕ) : Prop :=
  ∃ p ∈ K, Normal D p ∧ ζ ∈ dom p ∧ D.st ζ (apply p ζ) i j

/-- The set of natural numbers named by `ν`. -/
def ev (K : Set ZFSet.{u}) (ν : ZFSet.{u}) : Set ℕ := {i | ∃ t ∈ K, ZFSet.pair (zfNat i) t ∈ ν}

/-- From `k` on, the permutation of the stage `α` keeps the promises in `L`. -/
def Keeps (D : Code.{u}) (K : Set ZFSet.{u}) (α L : ZFSet.{u}) (k : ℕ) : Prop :=
  Cut (tow D K α) k ∧ ∀ ζ ν, ZFSet.pair ζ ν ∈ L → Follows k (tow D K α) (tow D K ζ) (ev K ν)

/-- The promises in `L` can be kept from `k` on by the permutation of some stage before `β`. -/
def Coh (D : Code.{u}) (K : Set ZFSet.{u}) (β L : ZFSet.{u}) (k : ℕ) : Prop :=
  L = ∅ ∨ ∃ α ∈ β, Keeps D K α L k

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

/-- The height of a stem is unique. -/
theorem IsStem.unique {k k' : ℕ} {f : ℕ → ℕ → Prop} (h : IsStem k f) (h' : IsStem k' f) :
    k = k' :=
  (h'.cut_le h.cut).antisymm (h.cut_le h'.cut)

/-- The empty relation is a stem of height zero. -/
theorem isStem_zero {f : ℕ → ℕ → Prop} (h : ∀ i j, ¬ f i j) : IsStem 0 f where
  func h' := (h _ _ h').elim
  inj h' := (h _ _ h').elim
  lt h' := (h _ _ h').elim
  cut _ h' := absurd h' (by omega)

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
  rcases hc with h0 | ⟨α, -, hα, hf⟩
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
  refine ⟨hL, fun ζ ν hx ↦ ?_, fun ζ hζ ↦ ?_, fun ζ hζ ↦ ?_⟩
  · have := pair_mem_low.mp hx
    exact hd.mpr ⟨h.level ζ ν this.1, this.2⟩
  · rw [apply_restrict hp (hd.mp hζ).1 (hd.mp hζ).2]
    exact h.stem ζ (hd.mp hζ).1
  · rw [apply_restrict hp (hd.mp hζ).1 (hd.mp hζ).2, h.prom ζ (hd.mp hζ).1,
      low_low (hγ ζ (hd.mp hζ).2)]

end TopologyByExample.Forcing.Tower
