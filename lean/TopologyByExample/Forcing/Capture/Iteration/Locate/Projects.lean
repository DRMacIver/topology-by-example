/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Support
public import TopologyByExample.Forcing.Capture.Localize.Borel.Limit

/-!
# Pure projection and reduction to names independent of the remaining patterns

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η α β δ d e U : ZFSet.{u}}

open CaptureIteration CaptureIteration.Plan CaptureWide

variable {C : Plan M.carrier true} {I : C.Iter f i} {K : C.Iter f j} {R : C.Iter f δ}

/-- A segment projects every Borel name in the indicated arity. -/
def Projects (I : C.Iter f i) (K : C.Iter f j) (X m : ZFSet.{u}) :=
  ∀ E, Borel K.augmented X m E →
    Borel I.augmented X m (C.rho f i j (tuples M.carrier X m) E)

/-- Projection to all preceding stages on arbitrary finite powers. -/
def Below (K : C.Iter f j) (X : ZFSet.{u}) :=
  ∀ i, ∀ I : C.Iter f i, i ⊆ j → ∀ m ∈ ZFSet.omega.{u}, Projects I K X m

/-- Projection at a single cut. -/
theorem self (I : C.Iter f i) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) :
    Projects I I X m := by
  intro E he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  exact CaptureBorel.borel_congr hx hm he (I.rho_code I ht he.mem)
    fun _ hg _ ht' ↦ (I.rho_self hg ht ht' he.toCode).symm

/-- Compose projections at an intermediate cut. -/
theorem compose (hi : i ⊆ j) (hj : j ⊆ δ) (hs : C.Sound f δ) (hr : Mixing R)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (h₁ : Projects I K X m) (h₂ : Projects K R X m) : Projects I R X m := by
  intro E he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  exact CaptureBorel.borel_congr hx hm (h₁ _ (h₂ _ he)) (I.rho_code R ht he.mem)
    fun _ hg _ ht' ↦ hr.rho_compose I K hi hj hs ht ht' he.toCode hg

/-- To project a Borel event on a product, it suffices to project
the names that ignore the remaining patterns. The first step is to
freeze a name at the given tail and use its old representative. -/
theorem of_plain (hi : i ⊆ j) (h : Safe K) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hp : ∀ E, Borel K.poset X m E → Borel I.augmented X m
      (C.rho f i j (tuples M.carrier X m)
        (plain K.poset (C.sys.tail K.mem) (tuples M.carrier X m) E))) :
    Projects I K X m := by
  intro E he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  refine Borel.of_happens (I.rho_code K ht he.mem) hx hm fun J hj ↦ ?_
  obtain ⟨G, H, hg, hh, rfl⟩ := split_generic hj
  have hs := pattern_of_generic (C := C) hh
  obtain ⟨y, hy, hys, F, hf, hr⟩ := read_pattern h hx hm he (hs.tail I.mem K.mem hi)
  have hv : M.carrier ⊆ (M.extend _ hj).carrier := subset_genericExtension _ hj.one_mem
  refine ((hp F hf).happens hx hm hj).of_iff fun t ht' ↦ ?_
  rw [tuples_ext hv hx hm] at ht'
  rw [I.happens_rho K hi hg hh ht', I.happens_rho K hi hg hh ht']
  exact (hr.replace hy hs.fn hys ht' hf.toCode).symm

/-- Borel projections may be proved by testing pure witnesses
in the smaller extension for every pattern. -/
theorem of_witness (hi : i ⊆ j) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (h : ∀ E, Borel K.augmented X m E → ∀ G, ∀ hg : IsGeneric I.poset G, ∀ s,
      C.Pattern i s → Test (M.extend _ hg).carrier X m (K.Witness i G s E)) :
    Projects I K X m := by
  intro E he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  refine Borel.of_happens (I.rho_code K ht he.mem) hx hm fun J hj ↦ ?_
  obtain ⟨G, H, hg, hh, rfl⟩ := split_generic hj
  have hs := pattern_of_generic (C := C) hh
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hsub := inclusion hg hh hj
  refine (CaptureSucc.test_up hsub (hv hx) hm (h _ he _ hg _ hs)).of_iff fun t ht' ↦ ?_
  rw [tuples_ext (hv.trans hsub) hx hm] at ht'
  exact (I.happens_rho K hi hg hh ht').symm

end TopologyByExample.Forcing.CaptureLocate
