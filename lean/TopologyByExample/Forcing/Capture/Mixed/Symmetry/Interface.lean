/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Transfer.Quotient
public import TopologyByExample.Forcing.Capture.Mixed.Basic.All
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing

/-!
# Symmetry data for the final stage

A permutation of unused slots changes the allocation of the discrete
coordinates. The tokens naming those slots move with them. Thus the
orders on tokens are literally unchanged through the given cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J J' I₀ I₁ : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- A code built from small ordinals by forming sets of size at most
the first uncountable cardinal. -/
inductive Simple (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} → Prop where
  /-- Every ordinal below the second uncountable cardinal. -/
  | ordinal {x : ZFSet.{u}} : x ∈ aleph2In V → Simple V x
  /-- Closure under small sets. -/
  | small {x : ZFSet.{u}} : x ∈ V → HasInjectionIn V x (aleph1In V) →
      (∀ y ∈ x, Simple V y) → Simple V x

namespace Simple

/-- A simple code belongs to the universe. -/
theorem mem (h : Simple V x) : x ∈ V := by
  cases h with
  | ordinal h => exact trans aleph2In_mem h
  | small h _ _ => exact h

/-- A countable set of simple codes is simple. -/
theorem countable (hx : x ∈ V) (hc : IsCountableIn V x) (h : ∀ y ∈ x, Simple V y) :
    Simple V x :=
  .small hx (hasInjectionIn_trans hx omega_mem aleph1In_mem hc
    (hasInjectionIn_of_subset omega_mem
      (isOrdinal_aleph1In.subset_of_mem omega_mem_aleph1In))) h

/-- Unordered pairs of simple codes are simple. -/
theorem upair (hx : Simple V x) (hy : Simple V y) : Simple V {x, y} := by
  refine countable (insert_mem hx.mem (singleton_mem hy.mem))
    (isCountableIn_upair hx.mem hy.mem) ?_
  simp [hx, hy]

/-- Singletons of simple codes are simple. -/
theorem single (hx : Simple V x) : Simple V {x} :=
  countable (singleton_mem hx.mem) (isCountableIn_singleton hx.mem)
    (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx)

/-- Ordered pairs of simple codes are simple. -/
theorem pair (hx : Simple V x) (hy : Simple V y) : Simple V (ZFSet.pair x y) :=
  upair hx.single (upair hx hy)

/-- Every subset of the first uncountable ordinal in the model is simple. -/
theorem subset (hx : x ∈ V) (hs : x ⊆ aleph1In V) : Simple V x :=
  .small hx (hasInjectionIn_of_subset hx hs)
    (fun _ h ↦ .ordinal (isOrdinal_aleph2In.mem_trans (hs h) aleph1In_mem_aleph2In))

end Simple

/-- The pattern and real iterations supplied after the preparation. -/
structure Source (M : CTM.{u}) (R : ForcingPoset M.carrier) where
  /-- The preparation has the second uncountable chain condition. -/
  cc : HasAleph2CC M.carrier R
  /-- It preserves the first uncountable ordinal. -/
  first : ∀ {G} (hg : IsGeneric R G),
    aleph1In (M.extend R hg).carrier = aleph1In M.carrier
  /-- It preserves the second uncountable ordinal. -/
  second : ∀ {G} (hg : IsGeneric R G),
    aleph2In (M.extend R hg).carrier = aleph2In M.carrier
  /-- The horizontal orders, remaining patterns and recipe. -/
  layout : ∀ {G} (hg : IsGeneric R G), Layout (M.extend R hg)
  /-- The system includes the final cut. -/
  last : ∀ {G} (hg : IsGeneric R G), aleph2In M.carrier ∈ (layout hg).δ
  /-- A single name for the horizontal table. -/
  horizontal : ∃ E, CaptureIteration.Name R E ∧
    ∀ G, ∀ hg : IsGeneric R G, val G E = (layout hg).E
  /-- A single name for the pattern table. -/
  patterns : ∃ T, CaptureIteration.Name R T ∧
    ∀ G, ∀ hg : IsGeneric R G, val G T = (layout hg).T
  /-- Every horizontal condition has a small code. -/
  real : ∀ {G} (hg : IsGeneric R G), ∀ i ∈ aleph2In M.carrier, ∀ hi : i ∈ (layout hg).δ,
    ∀ p ∈ ((layout hg).hor hi).P, Simple (M.extend R hg).carrier p
  /-- Every pattern condition has a small code. -/
  pattern : ∀ {G} (hg : IsGeneric R G), ∀ i ∈ aleph2In M.carrier, ∀ hi : i ∈ (layout hg).δ,
    ∀ p ∈ ((layout hg).pat hi).P, Simple (M.extend R hg).carrier p

variable {R : ForcingPoset M.carrier}

namespace Source

variable (s : Source M R)

/-- Every proper cut belongs to the system. -/
theorem index (hg : IsGeneric R G) (ha : a ∈ aleph2In M.carrier) : a ∈ (s.layout hg).δ :=
  (s.layout hg).ord.mem_trans ha (s.last hg)

/-- The preparation and all initial posets through the specified cut
are unchanged by the new allocation of coordinates. -/
structure Same (hg : IsGeneric R G) (hg' : IsGeneric R G') (a : ZFSet.{u}) : Prop where
  /-- The preparation extensions agree. -/
  world : (M.extend R hg).carrier = (M.extend R hg').carrier
  /-- Equality of the horizontal and pattern orders. -/
  records : ∀ i, i ⊆ a → ∀ hi : i ∈ (s.layout hg).δ, ∀ hi' : i ∈ (s.layout hg').δ,
    record ((s.layout hg).hor hi) = record ((s.layout hg').hor hi') ∧
      record ((s.layout hg).pat hi) = record ((s.layout hg').pat hi')

/-- A family of condition lifts for the patterns in the specified slots.
Only incompatibility reflection is needed. -/
def Discrete (hg : IsGeneric R G) (hg' : IsGeneric R G') (ha : a ∈ aleph2In M.carrier)
    (F C : ZFSet.{u}) :=
  ∀ I, ∀ hi : IsGeneric ((s.layout hg').hor (s.index hg' ha)) I,
    let Q := quotient ((s.layout hg').cut (s.index hg' ha) (s.last hg')
      (isOrdinal_aleph2In.subset_of_mem ha)) hi
    let T := (s.layout hg).pat (s.index hg ha)
    ∃ f ∈ ((s.layout hg').world hi).carrier,
      (∀ t ∈ T.P, apply F t ⊆ C → apply f t ∈ Q.P) ∧
      ∀ t ∈ T.P, apply F t ⊆ C → ∀ u ∈ T.P, apply F u ⊆ C →
        Q.Compat (apply f t) (apply f u) → T.Compat t u

/-- An unused set of at most the first uncountable cardinal many slots
can be reassigned to discrete coordinates. -/
structure Symmetry : Prop where
  /-- Support bounds for preparation conditions and for patterns at
  long limit cuts closed under the supports of the horizontal names. -/
  move : ∃ f ∈ M.carrier, (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f ∧
    ∃ D ∈ M.carrier, (∀ p ∈ R.P, apply D p ⊆ aleph2In M.carrier ∧
      HasInjectionIn M.carrier (apply D p) (aleph1In M.carrier)) ∧
    ∀ G, ∀ hg : IsGeneric R G, ∀ a, ∀ ha : a ∈ aleph2In M.carrier,
      (∀ j ∈ a, apply f j ∈ a) → Limit a → ¬Short M.carrier a →
      ∃ F ∈ (M.extend R hg).carrier,
        (∀ t ∈ ((s.layout hg).pat (s.index hg ha)).P,
          apply F t ⊆ aleph2In M.carrier \ a ∧
          IsCountableIn (M.extend R hg).carrier (apply F t)) ∧
        ∀ C ∈ M.carrier, C ⊆ aleph2In M.carrier \ a →
          HasInjectionIn M.carrier C (aleph1In M.carrier) →
          ∃ G', ∃ hg' : IsGeneric R G', (∀ p ∈ R.P, apply D p ⊆ a → (p ∈ G ↔ p ∈ G')) ∧
            s.Same hg hg' a ∧ s.Discrete hg hg' ha F C

end Source

end TopologyByExample.Forcing.CaptureSymmetry
