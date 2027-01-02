/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferSuccessor
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The true conditions of a layered iteration

A sequence of sets of stems, one for each stage, decides which conditions of a layered iteration
are true: the stem of a true condition belongs to the set of its stage, and the later stems respect
values of its name that are decided by true conditions. The true conditions in a given set are
determined by this recursive description, they depend at each stage only on the earlier stems, and
they form a set in every transitive model containing the data.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

variable {M U : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel U] {Q : ForcingPoset M}
  {L : ZFSet.{u} → ForcingPoset M} {δ i j n k k' k₀ c s τ x : ZFSet.{u}}
  {St St' : ZFSet.{u} → ZFSet.{u} → Prop} {N : Set ZFSet.{u}}

/-- The stem `s` belongs to the class `St`, and the later stems in `St` respect values of the name
`τ` decided by members of `k`. -/
@[expose] def ObeysStems (k : ZFSet.{u}) (St : ZFSet.{u} → Prop) (s τ : ZFSet.{u}) : Prop :=
  St s ∧ ∀ v ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, s ⊆ v → St (snoc v a) →
    ∃ m ∈ ZFSet.omega.{u}, m ⊆ a ∧ ∃ t ∈ k, ZFSet.pair (ZFSet.pair v m) t ∈ τ

/-- The set `k` consists of the conditions in `n` with stages in `i` that are true for the stems
`St` and the true conditions `k₀` of the first order. -/
@[expose] def TrueSet (n k₀ : ZFSet.{u}) (St : ZFSet.{u} → ZFSet.{u} → Prop)
    (i k : ZFSet.{u}) : Prop :=
  ∀ x, x ∈ k ↔ x ∈ k₀ ∨ x ∈ n ∧ ∃ j ∈ i, ∃ c ∈ k, ∃ s ∈ natSeqs.{u}, ∃ τ, x = top c j s τ ∧
    ObeysStems k (St j) s τ

/-- The set of conditions in `N` and the true conditions of the first order. -/
structure Start (L : ZFSet.{u} → ForcingPoset M) (δ : ZFSet.{u}) (N : Set ZFSet.{u})
    (n k₀ : ZFSet.{u}) : Prop where
  mem_iff : ∀ x, x ∈ n ↔ x ∈ (L δ).P ∧ x ∈ N
  generic : GenericIn (L ∅) N k₀

theorem zero_stage (ho : ZFSet.IsOrdinal δ) : ∅ ∈ insert δ δ := by
  by_cases h : δ = ∅
  · exact h ▸ ZFSet.mem_insert _ _
  exact ZFSet.mem_insert_of_mem _ (empty_mem_of_isOrdinal ho h)

section

variable (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ) (hs : Start L δ N n k₀)
include hL ho

/-- Stages contained in another stage have fewer conditions. -/
theorem Layers.mono_subset (hi : i ∈ insert δ δ) (hj : j ∈ insert δ δ) (hji : j ⊆ i) :
    (L j).P ⊆ (L i).P := by
  have hoD := ZFSet.isOrdinal_succ ho
  rcases (hoD.mem hj).mem_or_subset (hoD.mem hi) with h | h
  · exact hL.mono ho hi h
  rw [hji.antisymm h]

include hs

/-- The true conditions of the first order belong to every stage. -/
theorem Start.sub (hi : i ∈ insert δ δ) (hx : x ∈ k₀) : x ∈ (L i).P :=
  hL.mono_subset ho hi (zero_stage ho) (ZFSet.empty_subset _) (hs.generic.sub x hx).1

omit ho in
/-- The parts of a condition in `n`. -/
theorem Start.of_top (hx : top c j s τ ∈ n) : j ∈ δ ∧ c ∈ (L j).P ∧ s ∈ natSeqs ∧ τ ∈ M ∧
    TotalName (L j) τ ∧ top c j s τ ∈ N :=
  have h := (hs.mem_iff _).mp hx
  have h' := hL.of_top_mem (ZFSet.mem_insert _ _) h.1
  ⟨h'.1, h'.2.1, h'.2.2.1, h'.2.2.2.1, h'.2.2.2.2, h.2⟩

/-- A condition of the first stage has no last stage. -/
theorem Start.not_top : top c j s τ ∉ k₀ := fun h ↦
  ZFSet.notMem_empty _ (hL.of_top_mem (zero_stage ho) (hs.generic.sub _ h).1).1

/-- True conditions belong to the stage and to `N`. -/
theorem TrueSet.sub (hk : TrueSet n k₀ St i k) (hi : i ∈ insert δ δ) (hx : x ∈ k) :
    x ∈ (L i).P ∧ x ∈ N := by
  rcases (hk x).mp hx with hx | ⟨hx, j, hj, c, hc, s, hsF, τ, rfl, -⟩
  · exact ⟨hs.sub hL ho hi hx, (hs.generic.sub x hx).2⟩
  obtain ⟨-, hc, hsF, hτ, hn, hN⟩ := hs.of_top hL hx
  exact ⟨hL.top_mem hi hj hc hsF hτ hn, hN⟩

/-- The true conditions with a last stage. -/
theorem TrueSet.top_iff (hk : TrueSet n k₀ St i k) :
    top c j s τ ∈ k ↔ top c j s τ ∈ n ∧ j ∈ i ∧ c ∈ k ∧ ObeysStems k (St j) s τ := by
  rw [hk]
  constructor
  · rintro (h | ⟨hx, j', hj, c', hc, s', -, τ', he, h⟩)
    · exact (hs.not_top hL ho h).elim
    obtain ⟨rfl, rfl, rfl, rfl⟩ := top_inj he
    exact ⟨hx, hj, hc, h⟩
  · rintro ⟨hx, hj, hc, h⟩
    exact .inr ⟨hx, j, hj, c, hc, s, (hs.of_top hL hx).2.2.1, τ, rfl, h⟩

/-- Two sets of true conditions agree on the common stages at which the stems agree. -/
theorem TrueSet.agree {i' : ZFSet.{u}} (hk : TrueSet n k₀ St i k) (hk' : TrueSet n k₀ St' i' k')
    (l : ZFSet.{u}) (hl : l ∈ insert δ δ) (hli : l ⊆ i) (hli' : l ⊆ i')
    (he : ∀ j ∈ l, ∀ s ∈ natSeqs.{u}, St j s ↔ St' j s) (x : ZFSet.{u}) (hx : x ∈ (L l).P) :
    x ∈ k ↔ x ∈ k' := by
  have hoD := ZFSet.isOrdinal_succ ho
  induction l using ZFSet.inductionOn generalizing x with
  | h l ih =>
  rcases (hL.mem_iff l hl x).mp hx with ⟨q, hq, rfl⟩ | ⟨j, hj, c, hc, s, hsF, τ, hτ, hn, rfl⟩
  · have key {St : ZFSet.{u} → ZFSet.{u} → Prop} {i k} (hk : TrueSet n k₀ St i k) :
        base q ∈ k ↔ base q ∈ k₀ := by
      rw [hk]
      exact or_iff_left fun ⟨_, _, _, _, _, _, _, _, h, _⟩ ↦ base_ne_top h
    rw [key hk, key hk']
  have hlj := (hoD.mem hl).isTransitive _ hj
  have ih' := ih j hj (stage_mem ho hl hj) (hlj.trans hli) (hlj.trans hli')
    fun a ha ↦ he a (hlj ha)
  rw [hk.top_iff hL ho hs, hk'.top_iff hL ho hs]
  refine and_congr_right fun _ ↦ and_congr (iff_of_true (hli hj) (hli' hj))
    (and_congr (ih' c hc) <| and_congr (he j hj s hsF) (forall₂_congr fun v hv ↦
      forall₂_congr fun a ha ↦ imp_congr_right fun _ ↦
        imp_congr (he j hj _ (snoc_mem_finSeqs hv ha)) (exists_congr fun m ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦ ?_)))
  refine and_congr_left fun hp ↦ ih' t ?_
  exact (ZFSet.pair_mem_prod.mp (hn.1 hp)).2

/-- The set of true conditions is determined by the stems. -/
theorem TrueSet.unique (hk : TrueSet n k₀ St i k) (hk' : TrueSet n k₀ St' i k')
    (hi : i ∈ insert δ δ) (he : ∀ j ∈ i, ∀ s ∈ natSeqs.{u}, St j s ↔ St' j s) : k = k' :=
  ZFSet.ext fun x ↦
    have h := hk.agree hL ho hs hk' i hi (fun _ h ↦ h) (fun _ h ↦ h) he x
    ⟨fun hx ↦ (h (hk.sub hL ho hs hi hx).1).mp hx, fun hx ↦ (h (hk'.sub hL ho hs hi hx).1).mpr hx⟩

/-- The true conditions of an earlier stage. -/
theorem TrueSet.restrict (hk : TrueSet n k₀ St i k) (hi : i ∈ insert δ δ) (hj : j ∈ i) :
    TrueSet n k₀ St j (ZFSet.sep (· ∈ (L j).P) k) := by
  have hj' := stage_mem ho hi hj
  have hoD := ZFSet.isOrdinal_succ ho
  intro x
  rw [ZFSet.mem_sep]
  have hob {l s τ} (hl : l ∈ j) (hn : TotalName (L l) τ) :
      ObeysStems k (St l) s τ ↔ ObeysStems (ZFSet.sep (· ∈ (L j).P) k) (St l) s τ := by
    refine and_congr_right fun _ ↦ forall₂_congr fun v hv ↦ forall₂_congr fun a ha ↦
      imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ exists_congr fun m ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦ ?_
    rw [ZFSet.mem_sep]
    refine and_congr_left fun hp ↦ (and_iff_left ?_).symm
    exact hL.mono ho hj' hl (ZFSet.pair_mem_prod.mp (hn.1 hp)).2
  constructor
  · rintro ⟨hx, hxj⟩
    rcases (hk x).mp hx with hx | ⟨hx, l, hl, c, hc, s, hsF, τ, rfl, h⟩
    · exact .inl hx
    obtain ⟨hlj, hcP, -, -, hn⟩ := hL.of_top_mem hj' hxj
    exact .inr ⟨hx, l, hlj, c, ZFSet.mem_sep.mpr ⟨hc, hL.mono ho hj' hlj hcP⟩, s, hsF, τ, rfl,
      (hob hlj hn).mp h⟩
  · rintro (hx | ⟨hx, l, hl, c, hc, s, hsF, τ, rfl, h⟩)
    · exact ⟨(hk x).mpr (.inl hx), hs.sub hL ho hj' hx⟩
    obtain ⟨-, hcP, -, hτ, hn, -⟩ := hs.of_top hL hx
    exact ⟨(hk _).mpr (.inr ⟨hx, l, (hoD.mem hi).isTransitive _ hj hl, c,
      (ZFSet.mem_sep.mp hc).1, s, hsF, τ, rfl, (hob hl hn).mpr h⟩),
      hL.top_mem hj' hl hcP hsF hτ hn⟩

omit [TransitiveModel U] in
/-- The true conditions of a successor stage are those of `IsNextFilter`. -/
theorem TrueSet.next (hk : TrueSet n k₀ St (insert j j) k) (hj : j ∈ δ) {h : ZFSet.{u}}
    (hh : ∀ s ∈ natSeqs.{u}, St j s ↔ s ⊆ h) :
    IsNextFilter N L j (ZFSet.sep (· ∈ (L j).P) k) h k := by
  have hi := succ_stage_mem ho hj
  have hjs := ZFSet.mem_insert j j
  have hob {s τ} (hsF : s ∈ natSeqs) (hn : TotalName (L j) τ) :
      ObeysStems k (St j) s τ ↔ Obeys (ZFSet.sep (· ∈ (L j).P) k) h s τ := by
    refine and_congr (hh s hsF) (forall₂_congr fun v hv ↦ forall₂_congr fun a ha ↦
      imp_congr_right fun _ ↦ imp_congr (hh _ (snoc_mem_finSeqs hv ha)) (exists_congr fun m ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦ ?_))
    rw [ZFSet.mem_sep]
    exact and_congr_left fun hp ↦ (and_iff_left (ZFSet.pair_mem_prod.mp (hn.1 hp)).2).symm
  intro x
  constructor
  · intro hx
    obtain ⟨hxP, hxN⟩ := hk.sub hL ho hs hi hx
    rcases (hL.mem_succ_iff ho hi).mp hxP with hxj | ⟨c, hc, s, hsF, τ, hτ, hn, rfl⟩
    · exact .inl (ZFSet.mem_sep.mpr ⟨hx, hxj⟩)
    obtain ⟨-, -, hck, h'⟩ := (hk.top_iff hL ho hs).mp hx
    exact .inr ⟨c, ZFSet.mem_sep.mpr ⟨hck, hc⟩, s, τ, rfl, hxN, hxP, (hob hsF hn).mp h'⟩
  · rintro (hx | ⟨c, hc, s, τ, rfl, hxN, hxP, h'⟩)
    · exact (ZFSet.mem_sep.mp hx).1
    obtain ⟨-, -, hsF, -, hn⟩ := hL.of_top_mem hi hxP
    exact (hk.top_iff hL ho hs).mpr ⟨(hs.mem_iff _).mpr ⟨hL.mono_subset ho (ZFSet.mem_insert _ _)
      hi (fun a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim (fun h ↦ h ▸ hj) fun h ↦
        ho.isTransitive _ hj h)
      hxP, hxN⟩, hjs, (ZFSet.mem_sep.mp hc).1, (hob hsF hn).mpr h'⟩

end

/-- The true conditions form a set in every transitive model containing the data. -/
theorem exists_trueSet (hn : n ∈ U) (hk₀ : k₀ ∈ U) (hi : i ∈ U) (hSt : Definable2 U St) :
    ∃ k ∈ U, TrueSet n k₀ St i k := by
  have hF : natSeqs.{u} ∈ U := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ U := omega_mem
  let R (C x : ZFSet.{u}) := x ∈ k₀ ∨ x ∈ n ∧ ∃ j ∈ i, ∃ c ∈ C, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ U,
    x = top c j s τ ∧ ObeysStems C (St j) s τ
  have hR : Definable2 U R := by unfold R ObeysStems top snoc; zfdef [hSt]
  obtain ⟨k, hk⟩ := inductiveClosure (union_mem hk₀ hn) hR
  have hmono {C x} (hC : C ⊆ k) (h : R C x) : R k x := by
    refine h.imp id fun ⟨hx, j, hj, c, hc, s, hs, τ, hτ, he, h1, h2⟩ ↦ ⟨hx, j, hj, c, hC hc, s, hs,
      τ, hτ, he, h1, fun v hv a ha hsv hva ↦ ?_⟩
    obtain ⟨m, hm, hma, t, ht, hp⟩ := h2 v hv a ha hsv hva
    exact ⟨m, hm, hma, t, hC ht, hp⟩
  have hiff (x : ZFSet.{u}) : x ∈ k ↔ R k x := by
    refine ⟨fun hx ↦ hk.ind (R k) (fun C _ hC _ x _ h ↦ hmono hC h) x hx, fun h ↦
      hk.step k hk.mem (fun _ h ↦ h) x (ZFSet.mem_union.mpr (h.imp id And.left)) h⟩
  refine ⟨k, hk.mem, fun x ↦ (hiff x).trans (or_congr Iff.rfl (and_congr_right fun hx ↦
    exists_congr fun j ↦ and_congr_right fun _ ↦ exists_congr fun c ↦ and_congr_right fun _ ↦
      exists_congr fun s ↦ and_congr_right fun _ ↦ exists_congr fun τ ↦
        ⟨fun h ↦ ⟨h.2.1, h.2.2⟩, fun h ↦ ⟨?_, h⟩⟩))⟩
  have h1 := trans hn hx
  rw [h.1] at h1
  exact (of_pair_mem (of_pair_mem (of_pair_mem h1).2).2).2

end TopologyByExample.Forcing.Hechler
