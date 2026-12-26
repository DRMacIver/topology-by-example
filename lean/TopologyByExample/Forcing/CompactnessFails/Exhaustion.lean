/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Cover
import TopologyByExample.Forcing.PartitionTight.System
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.PartitionTight.Ground
import all TopologyByExample.Forcing.PartitionTight.Stage
import all TopologyByExample.Forcing.PartitionTight.System
import all TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.Internal.Naturals

/-!
# A partition from an exhaustion of the reals

Suppose that the sets of natural numbers are the union of an increasing sequence of length `ω₁` of
families, and that a sequence of functions `h γ` is given. By recursion on the countable ordinals we
construct a family of pairwise disjoint closed subsets of the Cantor space. The new members at the
stage `α` avoid the earlier ones within bounds given by a function `h γ`, where `γ` is greater than
`α` and the sequence of the earlier sets belongs to the family `γ`. Hence a point belongs to a
member of the family if the functions `h γ` eventually bound the places at which the point is seen
to be outside given closed sets. The continuum hypothesis is not used.

The recursion is adapted from `TopologyByExample.Forcing.PartitionTight.System`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel PartitionTight PartitionForcing Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L D : ZFSet.{u}} {h : ZFSet.{u} → ℕ → ℕ}

/-- The rows of `L` are an increasing sequence of families of sets of natural numbers, and each such
set belongs to one of them. The rows of `D` are the graphs of the functions `h γ`. -/
structure IsExhaustion (V : Set ZFSet.{u}) [TransitiveModel V] (L D : ZFSet.{u})
    (h : ZFSet.{u} → ℕ → ℕ) : Prop where
  memL : L ∈ V
  memD : D ∈ V
  cover : ∀ S ∈ reals V, ∃ α ∈ aleph1In V, ZFSet.pair α (natSet S) ∈ L
  mono : ∀ β ∈ aleph1In V, ∀ α ∈ β, ∀ x, ZFSet.pair α x ∈ L → ZFSet.pair β x ∈ L
  graph : ∀ γ ∈ aleph1In V, ∀ j v : ℕ, ZFSet.pair γ (zfNat (Nat.pair j v)) ∈ D ↔ v = h γ j

/-- The point `x` is eventually seen to be outside the closed sets given by data in the families, at
places bounded by the functions `h γ`. -/
@[expose] def Tame (V : Set ZFSet.{u}) [TransitiveModel V] (L : ZFSet.{u})
    (h : ZFSet.{u} → ℕ → ℕ) (x : ℕ → Bool) : Prop :=
  ∃ α ∈ aleph1In V, ∀ γ ∈ aleph1In V, α ∈ γ → ∀ G : Set ℕ, ZFSet.pair γ (natSet G) ∈ L →
    (∀ j, ¬ InBody (setsOf G j) x) → ∃ n, ∀ m, n ≤ m → EarlyAt (setsOf G) (h γ) m x

/-- The set `U` codes the new sets for the data and the bounds in `G`. -/
private structure Next (G U : Set ℕ) : Prop where
  bound : ∀ j v, InRow U 0 j v ↔ ∃ m b, j = m + 1 ∧ v = Nat.pair 0 b ∧ InRow G 1 m b
  sets : ∀ i s, InRow U 1 i s ↔ ∃ s' : Str, encode s' = s ∧
    s' ∈ stageSet (setsOf G) (Bound U) i

private theorem Next.bound_iff {G U : Set ℕ} (hn : Next G U) (m b : ℕ) :
    Bound U m b ↔ InRow G 1 m b := by
  constructor
  · rintro ⟨v, hv, rfl⟩
    obtain ⟨m', b, hm, rfl, h⟩ := (hn.bound _ _).mp hv
    obtain rfl : m = m' := by omega
    simpa using h
  · exact fun h ↦ ⟨_, (hn.bound _ _).mpr ⟨m, b, rfl, rfl, h⟩, by simp⟩

/-- The relation is definable. -/
private theorem definable_next : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (P (natSet G) (natSet U) ↔ Next G U) := by
  obtain ⟨W, hW, hW'⟩ := (uar_stageSet (V := V)).name
  have hW' (G U : Set ℕ) (i : ℕ) (s : Str) :
    s ∈ stageSet (setsOf G) (Bound U) i ↔ W G U (i, s) := hW' G U (i, s)
  refine UAr.definable (UAr.of_iff (R := fun G U (_ : ℕ) ↦
    (∀ j v : ℕ, Nat.pair 0 (Nat.pair j v) ∈ U ↔ ∃ m b : ℕ, j = m + 1 ∧ v = Nat.pair 0 b ∧
      Nat.pair 1 (Nat.pair m b) ∈ G) ∧
    ∀ i s : ℕ, Nat.pair 1 (Nat.pair i s) ∈ U ↔ ∃ s' : Str, encode s' = s ∧ W G U (i, s')) ?_
    fun G U p ↦ by
      simp only [← hW']
      exact ⟨fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩, fun ⟨h₁, h₂⟩ ↦ ⟨h₁, h₂⟩⟩)
  uarith [hW, Primrec₂.natPair]

/-- The new sets exist in the model. -/
private theorem exists_next {G : Set ℕ} (hG : G ∈ reals V) : ∃ U ∈ reals V, Next G U := by
  have hA := arithClosed_reals (V := V)
  have hGA : Ar (reals V) (fun n : ℕ ↦ n ∈ G) := by unfold Ar; simpa using hG
  let U₀ : Set ℕ := {n | n.unpair.1 = 0 ∧ ∃ m b : ℕ, n.unpair.2.unpair.1 = m + 1 ∧
    n.unpair.2.unpair.2 = Nat.pair 0 b ∧ Nat.pair 1 (Nat.pair m b) ∈ G}
  have hU₀ : U₀ ∈ reals V := by
    have : Ar (reals V) (fun n : ℕ ↦ n.unpair.1 = 0 ∧ ∃ m b : ℕ, n.unpair.2.unpair.1 = m + 1 ∧
        n.unpair.2.unpair.2 = Nat.pair 0 b ∧ Nat.pair 1 (Nat.pair m b) ∈ G) := by
      arith hA [hGA, Primrec₂.natPair, Primrec.unpair]
    unfold Ar at this
    simpa [U₀] using this
  obtain ⟨W, hW, hW'⟩ : ∃ W : ℕ × Str → Prop, Ar (reals V) W ∧ ∀ i s,
      s ∈ stageSet (setsOf G) (Bound U₀) i ↔ W (i, s) :=
    ⟨_, uar_stageSet.ar hG hU₀, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨F, hF, hF'⟩ : ∃ F : ℕ → Prop, Ar (reals V) F ∧ ∀ n, n ∈ U₀ ↔ F n :=
    ⟨_, by unfold Ar; simpa using hU₀, fun _ ↦ Iff.rfl⟩
  let U : Set ℕ := {n | F n ∨ (n.unpair.1 = 1 ∧
    ∃ s : Str, encode s = n.unpair.2.unpair.2 ∧ W (n.unpair.2.unpair.1, s))}
  have hU : U ∈ reals V := by
    have : Ar (reals V) (fun n : ℕ ↦ F n ∨ (n.unpair.1 = 1 ∧
        ∃ s : Str, encode s = n.unpair.2.unpair.2 ∧ W (n.unpair.2.unpair.1, s))) := by
      arith hA [hF, hW, Primrec.unpair]
    unfold Ar at this
    simpa using this
  have hU0 (j v : ℕ) : InRow U₀ 0 j v ↔ ∃ m b, j = m + 1 ∧ v = Nat.pair 0 b ∧ InRow G 1 m b := by
    simp [InRow, U₀]
  have hU1 (j v : ℕ) : InRow U 0 j v ↔ InRow U₀ 0 j v := by
    simp only [InRow, U, Set.mem_ofPred_eq, ← hF']
    simp
  have hB : Bound U = Bound U₀ := by
    funext m b
    simp only [Bound, hU1]
  have hn1 (i s : ℕ) : ¬ F (Nat.pair 1 (Nat.pair i s)) := by
    rw [← hF']
    simp [U₀]
  refine ⟨U, hU, fun j v ↦ (hU1 j v).trans (hU0 j v), fun i s ↦ ?_⟩
  rw [hB]
  simp [InRow, U, hW', hn1]

/-! ### The recursion -/

/-- The functions used to take codes apart. -/
private def comps : ℕ → ℕ → ℕ
  | 0, n => n.unpair.1
  | 1, n => n.unpair.2.unpair.1.unpair.1
  | 2, n => Nat.pair 1 (Nat.pair n.unpair.2.unpair.1.unpair.2 n.unpair.2.unpair.2)
  | 3, n => n.unpair.2
  | 4, n => n.unpair.2.unpair.1
  | _, n => n.unpair.2.unpair.2

private theorem primrec_comps (i : ℕ) : Nat.Primrec (comps i) := by
  have h₁ : Primrec fun n : ℕ ↦ n.unpair.1 := Primrec.fst.comp .unpair
  have h₂ : Primrec fun n : ℕ ↦ n.unpair.2 := Primrec.snd.comp .unpair
  apply Primrec.nat_iff.mp
  match i with
  | 0 => exact h₁
  | 1 => exact h₁.comp (h₁.comp h₂)
  | 2 =>
    exact Primrec₂.natPair.comp (.const 1)
      (Primrec₂.natPair.comp (h₂.comp (h₁.comp h₂)) (h₂.comp h₂))
  | 3 => exact h₂
  | 4 => exact h₁.comp h₂
  | _ + 5 => exact h₂.comp h₂

omit [TransitiveModel V] in
private theorem comps_iff {φ : ℕ → ZFSet.{u}} (hφ : ∀ i, Width V (comps i) (φ i)) (i n m : ℕ) :
    ZFSet.pair (zfNat n) (zfNat m) ∈ φ i ↔ m = comps i n := CreatureQSet.Width.pair_iff (hφ i)

/-- The set `g` codes the earlier sets. -/
private def Codes₀ (P E : ZFSet.{u}) (φ : ℕ → ZFSet.{u}) (α r g : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, n ∈ g ↔ ZFSet.pair n (zfNat 0) ∈ φ 0 ∧
    ∃ x ∈ ZFSet.omega.{u}, ∃ n' ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ φ 1 ∧ ZFSet.pair n n' ∈ φ 2 ∧
      ∃ β ∈ α, ZFSet.pair α (ZFSet.pair x β) ∈ E ∧ ∃ u ∈ P, ZFSet.pair β u ∈ r ∧ n' ∈ u

/-- The set `g` codes the earlier sets, given by `g₀`, and the function with the index `γ`. -/
private def Codes₁ (D : ZFSet.{u}) (φ : ℕ → ZFSet.{u}) (γ g₀ g : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, n ∈ g ↔ n ∈ g₀ ∨ ZFSet.pair n (zfNat 1) ∈ φ 0 ∧
    ∃ w ∈ ZFSet.omega.{u}, ZFSet.pair n w ∈ φ 3 ∧ ZFSet.pair γ w ∈ D

/-- The step of the recursion. -/
private def StepAt (P W E L D : ZFSet.{u}) (φ : ℕ → ZFSet.{u}) (Φ : ZFSet.{u} → ZFSet.{u} → Prop)
    (α r u : ZFSet.{u}) : Prop :=
  ∃ γ ∈ W, α ∈ γ ∧ ∃ g₀ ∈ P, Codes₀ P E φ α r g₀ ∧ ZFSet.pair γ g₀ ∈ L ∧
    ∃ g ∈ P, Codes₁ D φ γ g₀ g ∧ Φ g u

private theorem natSet_mem_powersetIn {S : Set ℕ} (hS : S ∈ reals V) :
    natSet.{u} S ∈ powersetIn V ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hS, natSet_subset S⟩

private theorem exists_of_mem_powersetIn {x : ZFSet.{u}} (hx : x ∈ powersetIn V ZFSet.omega) :
    ∃ S ∈ reals V, natSet S = x := by
  obtain ⟨hxV, hxω⟩ := (mem_powersetIn omega_mem).mp hx
  obtain ⟨S, rfl⟩ := exists_natSet hxω
  exact ⟨S, hxV, rfl⟩

private theorem exists_stepAt {E : ZFSet.{u}} (hL : IsExhaustion V L D h) {φ : ℕ → ZFSet.{u}}
    (hφ : ∀ i, Width V (comps i) (φ i)) {Φ : ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (Φ (natSet G) (natSet U) ↔ Next G U))
    (hE : E ∈ V) {α r : ZFSet.{u}} (hα : α ∈ aleph1In V) (hr : r ∈ V) :
    ∃ u ∈ powersetIn V ZFSet.omega,
      StepAt (powersetIn V ZFSet.omega) (aleph1In V) E L D φ Φ α r u := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hP := powersetIn_mem hω
  have hαV := trans h1 hα
  have hD := hL.memD
  have hφm (i) := (hφ i).mem
  have hp0 := hφm 0; have hp1 := hφm 1; have hp2 := hφm 2; have hp3 := hφm 3
  have hn0 : zfNat.{u} 0 ∈ V := trans hω (zfNat_mem_omega 0)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  obtain ⟨G₀, hG₀, hc₀⟩ : ∃ G ∈ reals V, Codes₀ (powersetIn V ZFSet.omega) E φ α r (natSet G) := by
    refine ⟨{n | _}, mem_reals (P := fun n ↦ ZFSet.pair n (zfNat 0) ∈ φ 0 ∧
      ∃ x ∈ ZFSet.omega.{u}, ∃ n' ∈ ZFSet.omega.{u}, ZFSet.pair n x ∈ φ 1 ∧
        ZFSet.pair n n' ∈ φ 2 ∧ ∃ β ∈ α, ZFSet.pair α (ZFSet.pair x β) ∈ E ∧
          ∃ u ∈ powersetIn V ZFSet.omega, ZFSet.pair β u ∈ r ∧ n' ∈ u) (by zfdef)
            fun n ↦ Iff.rfl, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact zfNat_mem_natSet
  obtain ⟨β, hβ, hβL⟩ := hL.cover G₀ hG₀
  obtain ⟨γ, hγ, hαγ, hγL⟩ : ∃ γ ∈ aleph1In V, α ∈ γ ∧ ZFSet.pair γ (natSet G₀) ∈ L := by
    have hs := (isLimitOrdinal_aleph1In (M := V)).2.2
    have ho := isOrdinal_aleph1In (M := V)
    rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (ho.mem hβ) with h | rfl | h
    · exact ⟨β, hβ, h, hβL⟩
    · exact ⟨_, hs _ hα, ZFSet.mem_insert _ _,
        hL.mono _ (hs _ hα) _ (ZFSet.mem_insert _ _) _ hβL⟩
    · exact ⟨_, hs _ hα, ZFSet.mem_insert _ _,
        hL.mono _ (hs _ hα) _ (ZFSet.mem_insert_of_mem _ h) _ hβL⟩
  have hγV := trans h1 hγ
  obtain ⟨G, hG, hc⟩ : ∃ G ∈ reals V, Codes₁ D φ γ (natSet G₀) (natSet G) := by
    have hG₀' : natSet.{u} G₀ ∈ V := hG₀
    refine ⟨{n | _}, mem_reals (P := fun n ↦ n ∈ natSet G₀ ∨ ZFSet.pair n (zfNat 1) ∈ φ 0 ∧
      ∃ w ∈ ZFSet.omega.{u}, ZFSet.pair n w ∈ φ 3 ∧ ZFSet.pair γ w ∈ D) (by zfdef)
        fun n ↦ Iff.rfl, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact zfNat_mem_natSet
  obtain ⟨U, hU, hGU⟩ := exists_next hG
  exact ⟨_, natSet_mem_powersetIn hU, γ, hγ, hαγ, _, natSet_mem_powersetIn hG₀, hc₀, hγL, _,
    natSet_mem_powersetIn hG, hc, (hΦ G U hG hU).mpr hGU⟩

/-- The graph of the function `h γ`. -/
private def Graph (h : ZFSet.{u} → ℕ → ℕ) (γ : ZFSet.{u}) (m b : ℕ) : Prop := b = h γ m

private theorem graph_iff {γ : ZFSet.{u}} (m b : ℕ) : Graph h γ m b ↔ b = h γ m := Iff.rfl

/-- The data of a stage in terms of natural numbers. -/
private structure Stages (V : Set ZFSet.{u}) [TransitiveModel V] (E L C : ZFSet.{u})
    (h : ZFSet.{u} → ℕ → ℕ) (G U : ZFSet.{u} → Set ℕ) (γ : ZFSet.{u} → ZFSet.{u}) : Prop where
  subC : C ⊆ ZFSet.prod (Index V) ZFSet.omega
  enum : ∀ α ∈ aleph1In V, ∅ ∈ α → (∀ n : ℕ, ∃ β ∈ α, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E) ∧
    ∀ β ∈ α, ∃ n : ℕ, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E
  enum_unique : ∀ α β γ, ∀ n : ℕ, ZFSet.pair α (ZFSet.pair (zfNat n) β) ∈ E →
    ZFSet.pair α (ZFSet.pair (zfNat n) γ) ∈ E → β = γ
  sets : ∀ α ∈ aleph1In V, ∀ i s : ℕ,
    ZFSet.pair (ZFSet.pair α (zfNat i)) (zfNat s) ∈ C ↔ InRow (U α) 1 i s
  left : ∀ α ∈ aleph1In V, ∀ j s : ℕ, InRow (G α) 0 j s ↔
    ∃ β ∈ α, ZFSet.pair α (ZFSet.pair (zfNat j.unpair.1) β) ∈ E ∧ InRow (U β) 1 j.unpair.2 s
  late : ∀ α ∈ aleph1In V, γ α ∈ aleph1In V ∧ α ∈ γ α ∧ ZFSet.pair (γ α) (natSet (G α)) ∈ L
  stage : ∀ α ∈ aleph1In V, ∀ i s, InRow (U α) 1 i s ↔ ∃ s' : Str, encode s' = s ∧
    s' ∈ stageSet (setsOf (G α)) (Graph h (γ α)) i

/-- The recursion. -/
private theorem exists_stages (hL : IsExhaustion V L D h) :
    ∃ E, ∃ C ∈ V, ∃ G U γ, Stages V E L C h G U γ := by
  have hω := omega_mem (M := V)
  have hP := powersetIn_mem hω
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hLV := hL.memL
  have hD := hL.memD
  obtain ⟨E, hE, hEe, hEu⟩ := exists_enumeration (V := V)
  choose φ hφ using fun i ↦ CreatureQSet.exists_width_of_primrec (V := V) (primrec_comps i)
  obtain ⟨Φ, hΦd, hΦ⟩ := definable_next (V := V)
  have hφm (i) := (hφ i).mem
  have hp0 := hφm 0; have hp1 := hφm 1; have hp2 := hφm 2; have hp3 := hφm 3
  have hp4 := hφm 4; have hp5 := hφm 5
  have hn0 : zfNat.{u} 0 ∈ V := trans hω (zfNat_mem_omega 0)
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h0P : ∅ ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn hω).mpr ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨R, hR, hstep⟩ := exists_ord_seq_of_step h1 ho hP h0P
    (Step := StepAt (powersetIn V ZFSet.omega) (aleph1In V) E L D φ Φ)
    (by unfold StepAt Codes₀ Codes₁; zfdef [hΦd])
    fun α hα r hr _ _ ↦ exists_stepAt hL hφ hΦ hE hα hr
  obtain ⟨hRV, hRf⟩ := (mem_funsIn h1 hP).mp hR
  have hRn := isFunction_of_isFunc hRf
  have hRa {α} (hα : α ∈ aleph1In V) : ZFSet.pair α (apply R α) ∈ R :=
    pair_apply_mem hRn ((dom_eq_of_isFunc hRf).symm ▸ hα)
  have key : ∀ α ∈ aleph1In V, ∃ (G₀ G U : Set ℕ) (γ : ZFSet.{u}), natSet U = apply R α ∧
      γ ∈ aleph1In V ∧ α ∈ γ ∧ Codes₀ (powersetIn V ZFSet.omega) E φ α (restrict R α) (natSet G₀) ∧
      ZFSet.pair γ (natSet G₀) ∈ L ∧ Codes₁ D φ γ (natSet G₀) (natSet G) ∧ Next G U :=
    fun α hα ↦ by
      obtain ⟨γ, hγ, hαγ, g₀, hg₀, hc₀, hγL, g, hg, hc, hΦ'⟩ := hstep α hα
      obtain ⟨G₀, hG₀, rfl⟩ := exists_of_mem_powersetIn hg₀
      obtain ⟨G, hG, rfl⟩ := exists_of_mem_powersetIn hg
      obtain ⟨U, hU, hUR⟩ := exists_of_mem_powersetIn (apply_mem_codomain hRf hα)
      exact ⟨G₀, G, U, γ, hUR, hγ, hαγ, hc₀, hγL, hc, (hΦ G U hG hU).mp (hUR ▸ hΦ')⟩
  choose! G₀ G U γ hUR hγ hαγ hc₀ hγL hc hGU using key
  have hRU {α u n} (hα : α ∈ aleph1In V) (h : ZFSet.pair α u ∈ R) : zfNat n ∈ u ↔ n ∈ U α := by
    rw [← apply_eq_of_mem hRn h, ← hUR α hα]
    exact zfNat_mem_natSet
  -- The rows of the data.
  have hrow₀ {α} (hα : α ∈ aleph1In V) (j s : ℕ) : InRow (G₀ α) 0 j s ↔
      ∃ β ∈ α, ZFSet.pair α (ZFSet.pair (zfNat j.unpair.1) β) ∈ E ∧
        InRow (U β) 1 j.unpair.2 s := by
    have h := hc₀ α hα _ (zfNat_mem_omega (Nat.pair 0 (Nat.pair j s)))
    simp only [exists_mem_omega, comps_iff hφ, zfNat_mem_natSet, comps] at h
    refine h.trans ?_
    simp only [Nat.unpair_pair, true_and, exists_and_left, exists_eq_left]
    refine exists_congr fun β ↦ and_congr_right fun hβ ↦ and_congr_right fun _ ↦ ?_
    have hβ1 := ho.isTransitive _ hα hβ
    constructor
    · rintro ⟨u, -, h, hu⟩
      exact (hRU hβ1 (pair_mem_restrict.mp h).1).mp hu
    · exact fun h ↦ ⟨_, apply_mem_codomain hRf hβ1, pair_mem_restrict.mpr ⟨hRa hβ1, hβ⟩,
        (hRU hβ1 (hRa hβ1)).mpr h⟩
  have hrow₁ {α} (hα : α ∈ aleph1In V) (k j s : ℕ) : InRow (G α) k j s ↔
      InRow (G₀ α) k j s ∨ k = 1 ∧ s = h (γ α) j := by
    have h := hc α hα _ (zfNat_mem_omega (Nat.pair k (Nat.pair j s)))
    simp only [exists_mem_omega, comps_iff hφ, zfNat_mem_natSet, comps] at h
    refine h.trans (or_congr Iff.rfl ?_)
    simp only [Nat.unpair_pair, exists_eq_left, hL.graph _ (hγ α hα)]
    exact and_congr eq_comm Iff.rfl
  have hno₀ {α} (hα : α ∈ aleph1In V) (j s : ℕ) : ¬ InRow (G₀ α) 1 j s := by
    intro h'
    have h := hc₀ α hα _ (zfNat_mem_omega (Nat.pair 1 (Nat.pair j s)))
    simp only [exists_mem_omega, comps_iff hφ, zfNat_mem_natSet, comps] at h
    simpa using (h.mp h').1
  have hsets {α} (hα : α ∈ aleph1In V) : setsOf (G α) = setsOf (G₀ α) := by
    funext j
    ext s
    simp [setsOf, hrow₁ hα]
  let C := ZFSet.pairSep (fun b s ↦ ∃ β ∈ aleph1In V, ∃ i ∈ ZFSet.omega.{u}, b = ZFSet.pair β i ∧
    ∃ u ∈ powersetIn V ZFSet.omega, ZFSet.pair β u ∈ R ∧ ∃ n ∈ ZFSet.omega.{u}, n ∈ u ∧
      ZFSet.pair n (zfNat 1) ∈ φ 0 ∧ ZFSet.pair n i ∈ φ 4 ∧ ZFSet.pair n s ∈ φ 5)
    (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega
  have hC : C ∈ V := pairSep_mem (by zfdef) (prod_mem h1 hω) hω
  refine ⟨E, C, hC, G₀, U, γ, fun z hz ↦ ?_, hEe, hEu, fun α hα i s ↦ ?_,
    fun α hα ↦ hrow₀ hα, fun α hα ↦ ⟨hγ α hα, hαγ α hα, hγL α hα⟩, fun α hα i s ↦ ?_⟩
  · obtain ⟨b, hb, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hb, hs⟩
  · refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, β, hβ, i', -, he, u, -, hu, n, hn, hnu, h0, h3, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [comps_iff hφ] at h0 h3 h4
      rw [hRU hα hu] at hnu
      simp only [comps] at h0 h3 h4
      rw [InRow, h3, h4, h0, Nat.pair_unpair, Nat.pair_unpair]
      exact hnu
    · refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, zfNat_mem_omega i⟩,
        zfNat_mem_omega s⟩, α, hα, _, zfNat_mem_omega i, rfl, _, apply_mem_codomain hRf hα,
        hRa hα, _, zfNat_mem_omega _, (hRU hα (hRa hα)).mpr h, ?_, ?_, ?_⟩ <;>
      · rw [comps_iff hφ]
        simp [comps]
  · have hb : Bound (U α) = Graph h (γ α) := by
      funext m b
      refine propext (((hGU α hα).bound_iff m b).trans ?_)
      simp [hrow₁ hα, hno₀ hα, Graph]
    rw [(hGU α hα).sets i s, hb, hsets hα]

/-! ### The family -/

namespace Stages

variable {E C α : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ} {γ : ZFSet.{u} → ZFSet.{u}}

/-- The members of the family in terms of the stages. -/
private theorem sec_eq (H : Stages V E L C h G U γ) (hα : α ∈ aleph1In V) (i : ℕ) :
    sec C (ZFSet.pair α (zfNat i)) = stageSet (setsOf (G α)) (Graph h (γ α)) i := by
  ext s
  refine (H.sets α hα i _).trans ((H.stage α hα i _).trans ⟨?_, fun hs ↦ ⟨s, rfl, hs⟩⟩)
  rintro ⟨s', he, hs⟩
  exact encode_injective he ▸ hs

/-- The data of a stage are the earlier members of the family. -/
private theorem setsOf_eq (H : Stages V E L C h G U γ) (hα : α ∈ aleph1In V) {β : ZFSet.{u}}
    (hβ : β ∈ α) {j : ℕ} (hE : ZFSet.pair α (ZFSet.pair (zfNat j.unpair.1) β) ∈ E) :
    setsOf (G α) j = sec C (ZFSet.pair β (zfNat j.unpair.2)) := by
  have hβ1 := isOrdinal_aleph1In.isTransitive _ hα hβ
  ext s
  constructor
  · rintro (hs | hs)
    · rw [H.sec_eq hβ1]
      exact .inl hs
    · obtain ⟨γ, -, hγ, hs⟩ := (H.left α hα j _).mp hs
      obtain rfl := H.enum_unique _ _ _ _ hE hγ
      exact (H.sets _ hβ1 _ _).mpr hs
  · exact fun hs ↦ .inr ((H.left α hα j _).mpr ⟨β, hβ, hE, (H.sets _ hβ1 _ _).mp hs⟩)

/-- The members of the family are pairwise disjoint. -/
private theorem isDisjoint (H : Stages V E L C h G U γ) : IsDisjoint C (Index V) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hnew {α : ZFSet.{u}} (hα : α ∈ aleph1In V) {n σ x}
      (hx : InBody (Piece (setsOf (G α)) (Graph h (γ α)) n σ) x) :
      (∀ τ : Str, ¬ InBody (PointTree τ) x) ∧
        ∀ β ∈ α, ∀ i, ¬ InBody (sec C (ZFSet.pair β (zfNat i))) x := by
    refine ⟨fun τ hτ ↦ hx.avoid graph_iff (Nat.pair 0 (Nat.pair 0 (encode τ))) fun k ↦
      .inl ⟨encode τ, τ, by simp, encodek τ, hτ k⟩, fun β hβ i hi ↦ ?_⟩
    have h0 : ∅ ∈ α := by
      rcases (ho.mem hα).mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero) with h | h | h
      · exact (ZFSet.notMem_empty _ h).elim
      · exact (ZFSet.notMem_empty _ (h ▸ hβ)).elim
      · exact h
    obtain ⟨n, hn⟩ := (H.enum α hα h0).2 β hβ
    refine hx.avoid graph_iff (Nat.pair n i) ?_
    rw [H.setsOf_eq hα hβ (by simpa using hn)]
    simpa using hi
  refine ⟨H.subC, fun b n hb ↦ ?_, fun b hb s t hs ht ↦ ?_,
    fun b hb b' hb' x hx hx' ↦ ?_, fun σ ↦ ?_⟩
  · obtain ⟨hb', -⟩ := ZFSet.pair_mem_prod.mp (H.subC hb)
    obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.mp hb'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨s, hs, -⟩ := (H.stage α hα i _).mp ((H.sets α hα i n).mp hb)
    exact ⟨s, hs⟩
  · obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    rw [H.sec_eq hα] at hs ⊢
    rcases hs with ⟨k, σ, hi, hk, hs⟩ | ⟨k, n, σ, hi, hk, hs⟩
    · exact .inl ⟨k, σ, hi, hk, PointTree.prefix hs ht⟩
    · exact .inr ⟨k, n, σ, hi, hk, Piece.prefix graph_iff hs ht⟩
  · obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨α', hα', i', hi', rfl⟩ := ZFSet.mem_prod.mp hb'
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi'
    have hy := hx
    have hy' := hx'
    rw [H.sec_eq hα] at hx
    rw [H.sec_eq hα'] at hx'
    rcases stageSet_cases hx with ⟨k, σ, -, -, he⟩ | ⟨k, n, σ, hi, hk, he⟩ <;>
      rcases stageSet_cases hx' with ⟨k', σ', -, -, he'⟩ | ⟨k', n', σ', hi', hk', he'⟩ <;>
        rw [he] at hx <;> rw [he'] at hx'
    · rw [H.sec_eq hα, H.sec_eq hα', he, he']
      have hp := (inBody_pointTree.mp hx).symm.trans (inBody_pointTree.mp hx')
      ext s
      rw [mem_pointTree, mem_pointTree, hp]
    · exact ((hnew hα' hx').1 _ hx).elim
    · exact ((hnew hα hx).1 _ hx').elim
    · rcases (ho.mem hα).mem_trichotomous (ho.mem hα') with hlt | rfl | hlt
      · exact ((hnew hα' hx').2 _ hlt _ hy).elim
      · obtain ⟨rfl, rfl⟩ := hx.unique graph_iff hx'
        rw [H.sec_eq hα, H.sec_eq hα, he, he']
      · exact ((hnew hα hx).2 _ hlt _ hy').elim
  · have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V :=
      ho.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In
    refine ⟨ZFSet.pair ∅ (zfNat (Nat.pair 0 (encode σ))),
      ZFSet.pair_mem_prod.mpr ⟨h0, zfNat_mem_omega _⟩, ?_⟩
    rw [H.sec_eq h0]
    have hb : InBody (stageSet (setsOf (G ∅)) (Graph h (γ ∅)) (Nat.pair 0 (encode σ))) (point σ) :=
      fun k ↦ .inl ⟨_, σ, rfl, encodek σ, inBody_pointTree.mpr rfl k⟩
    rcases stageSet_cases hb with ⟨k, τ, hk, hτ, he⟩ | ⟨k, n, τ, hk, -⟩
    · obtain rfl := (Nat.pair_eq_pair.mp hk).2
      rw [he, Option.some.inj (hτ.symm.trans (encodek σ))]
    · exact absurd (Nat.pair_eq_pair.mp hk).1 (by omega)

/-- Each tame point belongs to a member of the family. -/
private theorem covers (H : Stages V E L C h G U γ) {x : ℕ → Bool} (hx : Tame V L h x) :
    ∃ b ∈ Index V, InBody (sec C b) x := by
  by_contra! hno
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨β, hβ, hx⟩ := hx
  have hα := (isLimitOrdinal_aleph1In (M := V)).2.2 β hβ
  have h0 : ∅ ∈ insert β β := by
    rcases (ho.mem hα).mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero) with h | h | h
    · exact (ZFSet.notMem_empty _ h).elim
    · exact (ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert β β)).elim
    · exact h
  obtain ⟨hγ, hαγ, hL⟩ := H.late _ hα
  have hout (j : ℕ) : ¬ InBody (setsOf (G (insert β β)) j) x := by
    obtain ⟨δ, hδ, hE⟩ := (H.enum _ hα h0).1 j.unpair.1
    rw [H.setsOf_eq hα hδ hE]
    exact hno _ (ZFSet.pair_mem_prod.mpr ⟨ho.isTransitive _ hα hδ, zfNat_mem_omega _⟩)
  obtain ⟨n, hn⟩ := hx _ hγ ((ho.mem hγ).isTransitive _ hαγ (ZFSet.mem_insert _ _)) _ hL hout
  obtain ⟨n, σ, hs⟩ := exists_inBody (β := Graph h (γ (insert β β))) graph_iff hout hn
  refine hno (ZFSet.pair (insert β β) (zfNat (Nat.pair 1 (encode (n, σ)))))
    (ZFSet.pair_mem_prod.mpr ⟨hα, zfNat_mem_omega _⟩) fun k ↦ ?_
  rw [H.sec_eq hα]
  exact .inr ⟨_, n, σ, rfl, encodek _, hs k⟩

end Stages

/-- **A partition from an exhaustion.** If the sets of natural numbers are the union of an
increasing sequence of length `ω₁`, and if for each point of the Cantor space the functions `h γ`
eventually bound the places at which it is seen to be outside closed sets from the families, then
the Cantor space has a partition into `ℵ₁` closed sets. -/
theorem closedPartitionIn_of_isExhaustion (hL : IsExhaustion V L D h)
    (ht : ∀ x : ℕ → Bool, {i | x i = true} ∈ reals V → Tame V L h x) : ClosedPartitionIn V := by
  obtain ⟨E, C, hC, G, U, γ, H⟩ := exists_stages hL
  exact closedPartitionIn_of_covered hC (prod_mem aleph1In_mem omega_mem) H.isDisjoint
    hasInjectionIn_index fun x hx ↦ H.covers (ht x hx)

end TopologyByExample.Forcing.CompactnessFails
