/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SupportSeparation.Avoid
public import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable supports for names

In a ccc forcing with countable supports, any countable family of membership questions
about a name can be read from countably many coordinates. We choose these supports
uniformly in the ground model. This allows us to avoid a different support at each
countable ordinal and gives closure bounds along any injective sequence of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The product of two countable subsets of ground sets is a countable subset
of their product. -/
theorem mem_cntSubsetsIn_prod {V : Set ZFSet.{u}} [TransitiveModel V] {A B X Y : ZFSet.{u}}
    (hX : X ∈ V) (hY : Y ∈ V) (hA : A ∈ cntSubsetsIn V X) (hB : B ∈ cntSubsetsIn V Y) :
    ZFSet.prod A B ∈ cntSubsetsIn V (ZFSet.prod X Y) := by
  obtain ⟨ha, hax, hc⟩ := (mem_cntSubsetsIn hX).mp hA
  obtain ⟨hb, hby, hd⟩ := (mem_cntSubsetsIn hY).mp hB
  refine (mem_cntSubsetsIn (prod_mem hX hY)).mpr
    ⟨prod_mem ha hb, fun z hz ↦ ?_, isCountableIn_prod ha hb hc hd⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hax hx, hby hy⟩

/-- A countably supported family of conditions testing independent bits. Switching one bit
preserves genericity and fixes all conditions whose support omits that bit. -/
structure IndependentBits {M : CTM.{u}} (P : ForcingPoset M.carrier) (I : ZFSet.{u}) where
  /-- The coordinates form a set in the ground model. -/
  indices : I ∈ M.carrier
  /-- A choice of support for each condition. -/
  support : ZFSet.{u}
  /-- All supports are chosen together in the ground model. -/
  support_mem : support ∈ M.carrier
  /-- Each support is a countable set of coordinates. -/
  supports : ZFSet.IsFunc P.P (cntSubsetsIn M.carrier I) support
  /-- A condition answering each bit positively. -/
  tests : ZFSet.{u}
  /-- All test conditions are chosen together in the ground model. -/
  tests_mem : tests ∈ M.carrier
  /-- Each coordinate has its own test. -/
  conditions : ZFSet.IsFunc I P.P tests
  /-- One test answer can be switched without changing genericity, any other
  test answer, or membership of any condition supported elsewhere. -/
  flip : ∀ G, IsGeneric P G → ∀ x ∈ I, ∃ H, IsGeneric P H ∧
    (∀ q ∈ P.P, x ∉ apply support q → (q ∈ G ↔ q ∈ H)) ∧
    (∀ y ∈ I, apply tests y ∈ H ↔ (apply tests y ∈ G ↔ y ≠ x))

namespace IndependentBits

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I : ZFSet.{u}}
  (B : IndependentBits P I)

/-- The values of a countable subfamily have a common countable superset. -/
private theorem cover {V : Set ZFSet.{u}} [TransitiveModel V] {X Y D F : ZFSet.{u}}
    (hX : X ∈ V) (hY : Y ∈ V) (hF : F ∈ V) (hf : ZFSet.IsFunc X (cntSubsetsIn V Y) F)
    (hd : D ∈ cntSubsetsIn V X) :
    ∃ S ∈ cntSubsetsIn V Y, ∀ d ∈ D, apply F d ⊆ S := by
  obtain ⟨hD, hs, hdc⟩ := (mem_cntSubsetsIn hX).mp hd
  have hr := restrict_mem hF hD
  have hn := isFunc_restrict_of_subset hf hs
  have hm := ran_mem hr
  have hc {A} (hA : A ∈ ran (restrict F D)) :=
    (mem_cntSubsetsIn hY).mp (ran_subset_of_isFunc hn hA)
  refine ⟨_, (mem_cntSubsetsIn hY).mpr ⟨sUnion_mem hm, fun x hx ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn hm (isCountableIn_ran hD hdc hr hn)
      (fun _ h ↦ (hc h).2.2)⟩, fun d h x hx ↦ ?_⟩
  · obtain ⟨_, hA, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact (hc hA).2.1 hx
  · exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨d, pair_mem_restrict.mpr
      ⟨pair_apply_mem_of_isFunc hf (hs h), h⟩⟩, hx⟩

variable {X τ : ZFSet.{u}}

/-- In a ccc forcing, the antichains testing membership in a name are countable. -/
private theorem nice (hcc : HasCCC M.carrier P) (hX : X ∈ M.carrier)
    (hτ : τ ∈ M.carrier) (hn : IsName P.P τ) :
    ∃ F ∈ M.carrier, ZFSet.IsFunc X (cntSubsetsIn M.carrier P.P) F ∧
      ∀ x ∈ X, ∀ G, IsGeneric P G → (x ∈ val G τ ↔ ∃ q ∈ apply F x, q ∈ G) := by
  obtain ⟨F, hF, -, hr⟩ := ccc_nice_antichain_map M P hX hτ hn
  obtain ⟨hm, hf⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp hF
  refine ⟨F, hm, ⟨fun z hz ↦ ?_, hf.2⟩, hr⟩
  obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  obtain ⟨ha, hu⟩ := (mem_antichainsIn P).mp hA
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn P.P_mem).mpr ⟨ha, hu.1, hcc A ha hu⟩⟩

local notation "W" => aleph1In M.carrier
local notation "w" => ZFSet.omega

/-- Choose countable supports in the ground for a definable family of countable
sets of membership questions. All generic filters agreeing away from a coordinate
outside the support give the same answers. -/
theorem localSupport (hcc : HasCCC M.carrier P) (hX : X ∈ M.carrier)
    (T : ZFSet.{u} → ZFSet.{u}) (hd : Definable2 M.carrier fun a x ↦ x ∈ T a)
    (ht : ∀ a ∈ W, T a ∈ cntSubsetsIn M.carrier X)
    (hτ : τ ∈ M.carrier) (hn : IsName P.P τ) :
    ∃ S ∈ M.carrier, ZFSet.IsFunc W (cntSubsetsIn M.carrier I) S ∧
      ∀ a ∈ W, ∀ ξ ∉ apply S a, ∀ G H, IsGeneric P G → IsGeneric P H →
        (∀ q ∈ P.P, ξ ∉ apply B.support q → (q ∈ G ↔ q ∈ H)) →
        ∀ x ∈ T a, x ∈ val G τ ↔ x ∈ val H τ := by
  obtain ⟨F, hF, hf, hr⟩ := nice hcc hX hτ hn
  have hs := B.support_mem
  let R (a S : ZFSet.{u}) := ∀ x ∈ X, x ∈ T a → ∀ q ∈ apply F x, apply B.support q ⊆ S
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hd]
  have hex (a) (ha : a ∈ W) : ∃ S ∈ cntSubsetsIn M.carrier I, R a S := by
    obtain ⟨Q, hQ, hFQ⟩ := cover hX P.P_mem hF hf (ht a ha)
    obtain ⟨S, hS, hQS⟩ := cover P.P_mem B.indices hs B.supports hQ
    exact ⟨S, hS, fun x _ h q hq ↦ hQS q (hFQ x h hq)⟩
  obtain ⟨S, hS, hSf, hm⟩ := exists_selector_of_definable aleph1In_mem
    (cntSubsetsIn_mem B.indices) hR hex
  refine ⟨S, hS, hSf, fun a ha ξ hξ G H hG hH h x hx ↦ ?_⟩
  have hx' := ((mem_cntSubsetsIn hX).mp (ht a ha)).2.1 hx
  have hq := ((mem_cntSubsetsIn P.P_mem).mp (apply_mem_codomain hf hx')).2.1
  rw [hr _ hx' G hG, hr _ hx' H hH]
  exact exists_congr fun q ↦ and_congr_right fun hmem ↦ h q (hq hmem)
    fun e ↦ hξ (hm a ha x hx' hx q hmem e)

/-- The ordinals up to and including `a`, together with all finite ordinals. -/
abbrev initial (a : ZFSet.{u}) := insert a a ∪ w

/-- The enlarged initial segment of a countable ordinal is still countable. -/
theorem initial_countable {V : Set ZFSet.{u}} [TransitiveModel V] {a : ZFSet.{u}}
    (ha : a ∈ aleph1In V) : initial a ∈ cntSubsetsIn V (aleph1In V) := by
  have hs := succ_mem_aleph1 ha
  have hm := trans aleph1In_mem hs
  refine (mem_cntSubsetsIn aleph1In_mem).mpr ⟨union_mem hm omega_mem, fun _ h ↦ ?_,
    isCountableIn_union hm omega_mem (isCountableIn_of_mem_aleph1In hs) isCountableIn_omega⟩
  exact (ZFSet.mem_union.mp h).elim (fun h ↦ mem_aleph1_trans h hs)
    (fun h ↦ omega_subset_aleph1In h)

/-- The endpoint belongs to the enlarged initial segment. -/
theorem mem_initial (a : ZFSet.{u}) : a ∈ initial a :=
  ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))

/-- All earlier ordinals belong to the enlarged initial segment. -/
theorem subset_initial (a : ZFSet.{u}) : a ⊆ initial a :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ h))

/-- All natural numbers belong to the enlarged initial segment. -/
theorem omega_subset_initial (a : ZFSet.{u}) : w ⊆ initial a :=
  fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- Along an injective sequence of bits, a fixed condition and the answers in
the initial square of a binary relation use only a bounded initial segment.
The bounds can be chosen together in the ground model. -/
theorem bounds (hcc : HasCCC M.carrier P) {j c : ZFSet.{u}} (hj : j ∈ M.carrier)
    (hi : IsInjection W I j) (hc : c ∈ P.P) (hτ : τ ∈ M.carrier) (hn : IsName P.P τ) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc W W h ∧
      ∀ b ∈ W, ∀ g ∈ W, g ∉ apply h b → ∀ G H, IsGeneric P G → IsGeneric P H →
        (∀ q ∈ P.P, apply j g ∉ apply B.support q → (q ∈ G ↔ q ∈ H)) →
        (c ∈ G ↔ c ∈ H) ∧ ∀ a ∈ initial b, ∀ i ∈ initial b,
          ZFSet.pair a i ∈ val G τ ↔ ZFSet.pair a i ∈ val H τ := by
  have hW : W ∈ M.carrier := aleph1In_mem
  obtain ⟨S, hS, hSf, hm⟩ := B.localSupport hcc (prod_mem hW hW)
    (fun b ↦ ZFSet.prod (initial b) (initial b)) (by unfold initial; zfdef)
    (fun _ h ↦ mem_cntSubsetsIn_prod hW hW (initial_countable h) (initial_countable h)) hτ hn
  obtain ⟨hC, hsC, hcC⟩ := (mem_cntSubsetsIn B.indices).mp (apply_mem_codomain B.supports hc)
  let R (b δ : ZFSet.{u}) := ∀ g ∈ W, g ∉ δ → apply j g ∉ apply B.support c ∪ apply S b
  have hd : Definable2 M.carrier R := by unfold R; zfdef
  have hex (b) (hb : b ∈ W) : ∃ δ ∈ W, R b δ := by
    obtain ⟨hT, hsT, hcT⟩ := (mem_cntSubsetsIn B.indices).mp (apply_mem_codomain hSf hb)
    let U := apply B.support c ∪ apply S b
    have hU := union_mem hC hT
    have hs : U ⊆ I := fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hsC h) (fun h ↦ hsT h)
    let A := ZFSet.sep (fun g ↦ apply j g ∈ U) W
    have hA : A ∈ M.carrier := sep_mem_of_definable (by zfdef) hW
    have hAS : HasInjectionIn M.carrier A U :=
      hasInjectionIn_of_isInjection_restrict hj hi hA ZFSet.sep_subset hU hs
        fun _ h ↦ ⟨_, (ZFSet.mem_sep.mp h).2, pair_apply_mem_of_isFunc hi.1 (ZFSet.sep_subset h)⟩
    obtain ⟨δ, hδ, hd⟩ := exists_bound_of_isCountableIn_aleph1 hA ZFSet.sep_subset
      (isCountableIn_of_hasInjectionIn hA hU hAS (isCountableIn_union hC hT hcC hcT))
    exact ⟨δ, hδ, fun g hg hgd h ↦ hgd (hd _ (ZFSet.mem_sep.mpr ⟨hg, h⟩))⟩
  obtain ⟨h, hh, hfn, hR⟩ := exists_selector_of_definable hW hW hd hex
  refine ⟨h, hh, hfn, fun b hb g hg hgb G H hG hH h ↦ ?_⟩
  have hmiss := hR b hb g hg hgb
  exact ⟨h c hc (fun e ↦ hmiss (ZFSet.mem_union.mpr (.inl e))), fun _ ha _ hi ↦
    hm b hb _ (fun e ↦ hmiss (ZFSet.mem_union.mpr (.inr e))) G H hG hH h _
      (ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩)⟩

end IndependentBits

end TopologyByExample.Forcing
