/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.NormalForm
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The section property in the ground model

We show that the set of points has the section property in the ground model. For a given Borel test
take a countable ordinal `δ` which is closed under the stages at which the test is locally constant
for the tuples of points of stages before `δ`, and such that every tree of a stage before `δ`
contains late points of stages before `δ`. If the test is satisfied by a point after `δ`, then this
point can be replaced by a point of a stage before `δ`.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight Encodable RandomGuess IndependentSplitting
  CreatureQSet
open TopologyByExample.EightModels.Trees (look)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r α β γ δ A : ZFSet.{u}}
  {G U : ZFSet.{u} → Set ℕ} {m n : ℕ} {S S' : Set ℕ}

/-- The point `y` belongs to a stage before `δ`. -/
def Before (δ : ZFSet.{u}) (y : Pt (points V U)) : Prop := ∃ α ∈ δ, y.val = pset U α

/-- A point which does not belong to a stage before `δ` belongs to a stage after each member
of `δ`. -/
theorem after_of_not_before (hδ : δ ∈ aleph1In V) (hβ : β ∈ δ) {y : Pt (points V U)}
    (h : ¬ Before δ y) : After β y := by
  obtain ⟨α, hα, hy⟩ := IsSystem.exists_stage_of_pt y
  refine ⟨α, hα, ?_, hy⟩
  rcases lt_trichotomy_aleph1 hα hδ with hc | hc | hc
  · exact (h ⟨α, hc, hy⟩).elim
  · exact hc ▸ hβ
  · exact mem_trans_aleph1 hα hβ hc

/-- The relation between tuples from a sequence of points and their descriptions by numbers is
definable. -/
theorem exists_tupleRel {P : ZFSet.{u}} {d : ℕ → Pt P} {D : Set ℕ}
    (hD : D ∈ reals V) (hd : ∀ i, (d i).val = row D i) :
    ∃ E : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V E ∧ ∀ C ∈ reals V, ∀ a : ℕ,
      E (natSet C) (zfNat a) ↔ ∃ (q : List ℕ) (k : ℕ), encode (q, k) = a ∧
        C = code (q.map d) k := by
  have hDV : natSet.{u} D ∈ V := hD
  obtain ⟨E, hE, hE'⟩ := exists_definable3 (N := V) (R := fun D C a ↦ ∃ q : List ℕ × ℕ,
    encode q = a ∧ (∀ b, Nat.pair 0 b ∈ C ↔ b = Nat.pair q.1.length q.2) ∧
      ∀ i k, Nat.pair (i + 1) k ∈ C ↔ ∃ j, q.1[i]? = some j ∧ Nat.pair j k ∈ D) (by
    uarith [Primrec₂.natPair])
  refine ⟨E (natSet D), by zfdef [hE], fun C hC a ↦ ?_⟩
  rw [hE' _ hD _ hC]
  have hdD (j k : ℕ) : k ∈ (d j).val ↔ Nat.pair j k ∈ D := by rw [hd]; rfl
  constructor
  · rintro ⟨⟨q, k⟩, hq, h₀, h₁⟩
    refine ⟨q, k, hq, eq_code (by simpa using h₀) fun i j ↦ (h₁ i j).trans ?_⟩
    rw [List.getElem?_map]
    cases q[i]? <;> simp [hdD]
  · rintro ⟨q, k, hq, rfl⟩
    refine ⟨(q, k), hq, by simp, fun i j ↦ ?_⟩
    rw [pair_succ_mem_code, List.getElem?_map]
    cases q[i]? <;> simp [hdD]

namespace IsSystem

variable (H : IsSystem V ι r G U)

include H

/-- The points of the stages before `δ` form a sequence in the model. -/
theorem exists_enum (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ) :
    ∃ d ∈ Seqs V (points V U), ∀ y, (∃ i, d i = y) ↔ Before δ y := by
  have hδV := trans aleph1In_mem hδ
  obtain ⟨P, hP, hP'⟩ := H.exists_pointRel
  have hPω := powersetIn_mem (omega_mem (M := V))
  obtain ⟨f, hf, hff, hs⟩ := ((isCountableIn_iff_empty_or_surj hδV).mp
    (isCountableIn_of_mem_aleph1In hδ)).resolve_left fun h ↦ by
      rw [h] at h0
      exact ZFSet.notMem_empty _ h0
  choose α hα hu using fun i : ℕ ↦ hff.2 _ (zfNat_mem_omega i)
  have hαδ (i : ℕ) : α i ∈ δ := (ZFSet.pair_mem_prod.mp (hff.1 (hα i))).2
  have hα1 (i : ℕ) := mem_aleph1_trans (hαδ i) hδ
  obtain ⟨D, hD, hDi⟩ := exists_real_of_definable (V := V) (P := fun i m ↦ ∃ α ∈ δ,
    ZFSet.pair i α ∈ f ∧ ∃ x ∈ powersetIn V ZFSet.omega.{u}, P α x ∧ m ∈ x) (by zfdef [hP])
  have hrow (i : ℕ) : row D i = pset U (α i) := by
    ext m
    refine (hDi i m).trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨α', -, h, x, hx, hαx, hm⟩
      obtain rfl := hu i α' h
      obtain ⟨x, kx, rfl⟩ := exists_real hx
      obtain rfl := (hP' _ (hα1 i) x kx).mp hαx
      exact zfNat_mem_natSet.mp hm
    · exact ⟨_, hαδ i, hα i, _, natSet_mem_powerset (H.pset_real (hα1 i)),
        (hP' _ (hα1 i) _ (H.pset_real (hα1 i))).mpr rfl, zfNat_mem_natSet.mpr h⟩
  refine ⟨fun i ↦ ⟨pset U (α i), H.pset_mem (hα1 i)⟩, ⟨D, hD, fun i ↦ (hrow i).symm⟩,
    fun y ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨i, rfl⟩
    exact ⟨_, hαδ i, rfl⟩
  · rintro ⟨β, hβ, hy⟩
    obtain ⟨i, hi, h⟩ := hs β hβ
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨i, Pt.ext (by rw [hy, hu i β h])⟩

/-- **Closing off.** Let `L` be a definable relation such that for each tuple `c` and each number
there is a stage in this relation to their code. Then there is a countable ordinal `δ` which is
closed under this relation, and such that each tree of a stage before `δ` has late points of stages
before `δ`. -/
theorem exists_closed {L : ZFSet.{u} → ZFSet.{u} → Prop} (hL : Definable2 V L)
    (h : ∀ (c : List (Pt (points V U))) (k : ℕ), ∃ β ∈ aleph1In V, L (natSet (code c k)) β) :
    ∃ δ ∈ aleph1In V, ∅ ∈ δ ∧ (∀ γ ∈ δ, ∀ T ∈ Trees U γ, ∃ α ∈ δ, γ ∈ α ∧
      Meets T (pset U α)) ∧ ∀ c : List (Pt (points V U)), (∀ y ∈ c, Before δ y) → ∃ γ ∈ δ,
        (∀ y ∈ c, Before γ y) ∧ ∀ k, ∃ β ∈ δ, L (natSet (code c k)) β := by
  obtain ⟨P, hP, hP'⟩ := H.exists_pointRel
  have hω := omega_mem (M := V)
  have ho := aleph1In_mem (M := V)
  have hPω := powersetIn_mem hω
  have hr := H.memr
  have hU := H.isSpace_points
  have hTm := hU.tspace.mem
  obtain ⟨M, hM, hM'⟩ := exists_definable3 (N := V) (R := fun g y a ↦ ∀ t : Str,
    (∀ (j : ℕ) (b : Bool), t[j]? = some b → (b = true ↔ j ∈ y)) →
      encode ((0 : ℕ), a, t) ∈ g) (by uarith)
  obtain ⟨W, hW, hW'⟩ := exists_definable3 (N := V) (R := fun z y i ↦
    (∀ k, k ∈ y ↔ Nat.pair (i + 1) k ∈ z) ∧ ∃ q : ℕ × ℕ, Nat.pair 0 (Nat.pair q.1 q.2) ∈ z ∧
      i < q.1) (by uarith [Primrec₂.natPair])
  -- the codes of tuples of points of stages before `γ`
  let I (γ C : ZFSet.{u}) : Prop := ∀ i ∈ ZFSet.omega.{u}, ∀ y ∈ powersetIn V ZFSet.omega.{u},
    W C y i → ∃ α ∈ γ, P α y
  have hI : Definable2 V I := by zfdef [hW, hP]
  have hIi {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In V) (c : List (Pt (points V U))) (k : ℕ) :
      I γ (natSet (code c k)) ↔ ∀ y ∈ c, Before γ y := by
    constructor
    · intro h y hy
      obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hy
      obtain ⟨α, hα, h⟩ := h _ (zfNat_mem_omega i) _ (natSet_mem_powerset (hU.real c[i]))
        ((hW' _ (hU.code_real _ _) _ (hU.real _) i).mpr ⟨fun j ↦ by simp [hi],
          (c.length, k), by simp, hi⟩)
      exact ⟨α, hα, (hP' α (mem_aleph1_trans hα hγ) _ (hU.real _)).mp h⟩
    · intro h i hi y hy hw
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨y, ky, rfl⟩ := exists_real hy
      obtain ⟨h₁, q, hq, hi⟩ := (hW' _ (hU.code_real _ _) _ ky i).mp hw
      simp only [pair_zero_mem_code, Nat.pair_eq_pair] at hq
      have hi : i < c.length := hq.1 ▸ hi
      obtain ⟨α, hα, h⟩ := h _ (List.getElem_mem hi)
      refine ⟨α, hα, (hP' α (mem_aleph1_trans hα hγ) _ ky).mpr ?_⟩
      rw [← h]
      exact Set.ext fun j ↦ (h₁ j).trans (by simp [hi])
  let Q (γ β : ZFSet.{u}) : Prop := (∀ a ∈ ZFSet.omega.{u}, ∃ g ∈ powersetIn V ZFSet.omega.{u},
    ZFSet.pair γ g ∈ r ∧ ∃ α ∈ β, γ ∈ α ∧ ∃ y ∈ powersetIn V ZFSet.omega.{u}, P α y ∧ M g y a) ∧
      ∀ C ∈ tspace (points V U), I γ C → ∃ α ∈ β, L C α
  have hQ : Definable2 V Q := by zfdef [hP, hM, hI, hL]
  obtain ⟨C, hC, hCc, hcl⟩ := exists_club_closed hQ fun γ hγ ↦ by
    have hγV := trans ho hγ
    obtain ⟨β₁, hβ₁, h₁⟩ := exists_countable_bound hω (isCountableIn_omega) (R := fun a α ↦
      ∃ g ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair γ g ∈ r ∧ γ ∈ α ∧
        ∃ y ∈ powersetIn V ZFSet.omega.{u}, P α y ∧ M g y a) (by zfdef [hP, hM]) fun a ha ↦ by
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨α, hα, hγα, hb⟩ := H.exists_pt ⟨γ, hγ, a, rfl⟩ hγ
      exact ⟨α, hα, _, natSet_mem_powerset (H.real hγ), (H.mem_func_iff hγ).mpr rfl, hγα, _,
        natSet_mem_powerset (H.pset_real hα), (hP' α hα _ (H.pset_real hα)).mpr rfl,
        (hM' _ (H.real hγ) _ (H.pset_real hα) a).mpr (meets_pset.mpr hb)⟩
    obtain ⟨d, ⟨D, hD, hd⟩, hdb⟩ := H.exists_enum (succ_mem_aleph1 hγ)
      (δ := insert γ γ) (by
        by_cases h0 : γ = ∅
        · exact h0 ▸ ZFSet.mem_insert _ _
        · rcases lt_trichotomy_aleph1 hγ zero_mem_aleph1 with hc | hc | hc
          · exact (ZFSet.notMem_empty _ hc).elim
          · exact (h0 hc).elim
          · exact ZFSet.mem_insert_of_mem _ hc)
    obtain ⟨E, hE, hEi⟩ := exists_tupleRel hD hd
    obtain ⟨β₂, hβ₂, h₂⟩ := exists_countable_bound hω (isCountableIn_omega) (R := fun a α ↦
      ∀ C ∈ tspace (points V U), E C a → L C α) (by zfdef [hE, hL]) fun a ha ↦ by
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      by_cases hq : ∃ q : List ℕ × ℕ, encode q = a
      · obtain ⟨⟨q, k⟩, rfl⟩ := hq
        obtain ⟨β, hβ, h⟩ := h (q.map d) k
        refine ⟨β, hβ, fun C hC hEC ↦ ?_⟩
        obtain ⟨-, l, n, rfl⟩ := ZFSet.mem_sep.mp hC
        obtain ⟨q', k', he, h'⟩ := (hEi _ (hU.code_real _ _) _).mp hEC
        obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he)
        exact h' ▸ h
      · refine ⟨∅, zero_mem_aleph1, fun C hC hEC ↦ ?_⟩
        obtain ⟨-, l, n, rfl⟩ := ZFSet.mem_sep.mp hC
        obtain ⟨q, k, h, -⟩ := (hEi _ (hU.code_real _ _) _).mp hEC
        exact (hq ⟨(q, k), h⟩).elim
    obtain ⟨β, hβ, hβ₁β, hβ₂β⟩ := exists_max hβ₁ hβ₂
    refine ⟨β, hβ, fun a ha ↦ ?_, fun C hC hIC ↦ ?_⟩
    · obtain ⟨α, hα, g, hg, h, h'⟩ := h₁ a ha
      exact ⟨g, hg, h, α, mem_trans_aleph1 hβ hα hβ₁β, h'⟩
    · obtain ⟨-, c, k, rfl⟩ := ZFSet.mem_sep.mp hC
      have hc := (hIi hγ c k).mp hIC
      choose f hf using fun y : {y // y ∈ c} ↦ (hdb y).mpr (let ⟨α, hα, h⟩ := hc y y.property
        ⟨α, ZFSet.mem_insert_of_mem _ hα, h⟩)
      obtain ⟨α, hα, h⟩ := h₂ _ (zfNat_mem_omega (encode (c.attach.map f, k)))
      refine ⟨α, mem_trans_aleph1 hβ hα hβ₂β, h _ hC ((hEi _ (hU.code_real _ _) _).mpr
        ⟨_, k, rfl, ?_⟩)⟩
      congr 1
      rw [List.map_map]
      refine (List.attach_map_subtype_val c).symm.trans (List.map_congr_left fun y _ ↦ ?_)
      exact (hf y).symm
  obtain ⟨δ, hδ⟩ : ∃ δ, δ ∈ C := by
    obtain ⟨δ, h, -⟩ := hCc.2.1 ∅ zero_mem_aleph1
    exact ⟨δ, h⟩
  have hδ1 := hCc.1 hδ
  obtain ⟨h0, hcl⟩ := hcl δ hδ
  refine ⟨δ, hδ1, h0, fun γ hγ T ⟨a, ha⟩ ↦ ?_, fun c hc ↦ ?_⟩
  · obtain ⟨β, hβ, -, β', hβ', h, -⟩ := hcl γ hγ
    obtain ⟨g, hg, hγg, α, hα, hγα, y, hy, hαy, hM⟩ := h _ (zfNat_mem_omega a)
    have hα := mem_trans_aleph1 hδ1 hα (mem_trans_aleph1 hδ1 hβ' hβ)
    have hα1 := mem_aleph1_trans hα hδ1
    have hγ1 := mem_aleph1_trans hγ hδ1
    obtain ⟨g, kg, rfl⟩ := exists_real hg
    obtain ⟨y, ky, rfl⟩ := exists_real hy
    obtain rfl := (H.mem_func_iff hγ1).mp hγg
    obtain rfl := (hP' α hα1 y ky).mp hαy
    exact ⟨α, hα, hγα, ha ▸ (hM' _ kg _ ky a).mp hM⟩
  · obtain ⟨γ, hγ, hcγ⟩ : ∃ γ ∈ δ, ∀ y ∈ c, Before γ y := by
      induction c with
      | nil => exact ⟨∅, h0, by simp⟩
      | cons y c ih =>
        obtain ⟨γ, hγ, h⟩ := ih fun z hz ↦ hc z (List.mem_cons_of_mem _ hz)
        obtain ⟨α, hα, hy⟩ := hc y List.mem_cons_self
        have hγ1 := mem_aleph1_trans hγ hδ1
        have hα1 := mem_aleph1_trans hα hδ1
        obtain ⟨γ', hγ', hγγ', hαγ'⟩ : ∃ γ' ∈ δ, γ ∈ γ' ∧ α ∈ γ' := by
          obtain ⟨β, hβ, hγβ, -⟩ := hcl γ hγ
          obtain ⟨β', hβ', hαβ', -⟩ := hcl α hα
          rcases lt_trichotomy_aleph1 hγ1 hα1 with hc | hc | hc
          · exact ⟨β', hβ', mem_trans_aleph1 (mem_aleph1_trans hβ' hδ1) hc hαβ', hαβ'⟩
          · exact ⟨β, hβ, hγβ, hc ▸ hγβ⟩
          · exact ⟨β, hβ, hγβ, mem_trans_aleph1 (mem_aleph1_trans hβ hδ1) hc hγβ⟩
        refine ⟨γ', hγ', fun z hz ↦ ?_⟩
        rcases List.mem_cons.mp hz with rfl | hz
        · exact ⟨α, hαγ', hy⟩
        · obtain ⟨ε, hε, h⟩ := h z hz
          exact ⟨ε, mem_trans_aleph1 (mem_aleph1_trans hγ' hδ1) hε hγγ', h⟩
    refine ⟨γ, hγ, hcγ, fun k ↦ ?_⟩
    obtain ⟨β, hβ, -, β', hβ', -, h⟩ := hcl γ hγ
    obtain ⟨α, hα, h⟩ := h _ (code_mem_tspace c k) ((hIi (mem_aleph1_trans hγ hδ1) c k).mpr hcγ)
    exact ⟨α, mem_trans_aleph1 hδ1 hα (mem_trans_aleph1 hδ1 hβ' hβ), h⟩

end IsSystem

/-! ### Patterns -/

/-- The tuple of the members of `l` with the places given by the code `s`. Missing members are
replaced by `y₀`. -/
def pattern {X : Type*} (y₀ : X) (s : ℕ) (l : List X) : List X :=
  ((decode s : Option (List ℕ)).getD []).map fun i ↦ l.getD i y₀

/-- The members of a tuple described by their places in another one. -/
theorem exists_pattern {X : Type*} (y₀ : X) {l l' : List X} (h : ∀ y ∈ l, y ∈ l') :
    ∃ s, pattern y₀ s l' = l := by
  choose f hf using fun y : {y // y ∈ l} ↦ List.mem_iff_getElem?.mp (h y y.property)
  refine ⟨encode (l.attach.map f), ?_⟩
  simp only [pattern, encodek, Option.getD_some, List.map_map]
  refine (List.map_congr_left fun y _ ↦ ?_).trans (List.attach_map_subtype_val l)
  simp [hf y]

/-- Substitution of a pattern whose code is contained in the number. -/
theorem Tests.pattern {N : Set ZFSet.{u}} [TransitiveModel N] {P : ZFSet.{u}} (hP : IsSpace N P)
    {R : List (Pt P) → ℕ → Prop} (hR : R ∈ Tests N P) {d : ℕ → Pt P} (hd : d ∈ Seqs N P) :
    (fun l k ↦ R (EightModels.pattern (d 0) k.unpair.1 l) k.unpair.2) ∈ Tests N P := by
  have h₁ : Primrec fun q : ℕ × ℕ ↦ q.2.unpair.1 :=
    Primrec.fst.comp (Primrec.unpair.comp .snd)
  have h₂ : Primrec fun q : ℕ × ℕ ↦ q.2.unpair.2 :=
    Primrec.snd.comp (Primrec.unpair.comp .snd)
  have h₃ : Primrec fun q : ℕ × ℕ ↦ (((decode q.2.unpair.1 : Option (List ℕ)).getD []).map
      Sum.inl : List (ℕ ⊕ ℕ)) :=
    Primrec.list_map (Primrec.option_getD.comp (Primrec.decode.comp h₁) (.const []))
      (Primrec.sumInl.comp .snd)
  convert comap hP hR hd h₂ h₃ using 3 with l k
  rw [List.map_map]
  rfl

namespace IsSystem

variable (H : IsSystem V ι r G U)

include H

/-- **The points have the section property in the ground model.** -/
theorem sectionProperty : SectionProperty V (points V U) := by
  classical
  intro R hR
  have hU := H.isSpace_points
  obtain ⟨d₀, hd₀, -⟩ := H.exists_enum (succ_mem_aleph1 zero_mem_aleph1) (ZFSet.mem_insert _ _)
  obtain ⟨B, hB, hBR⟩ := Tests.pattern hU hR hd₀
  have hBV := (mem_of_mem_borelIn hU.tspace.mem hB).1
  obtain ⟨L, hL, hL'⟩ := H.exists_constRel
  obtain ⟨δ, hδ, h0, hδT, hδL⟩ := H.exists_closed (L := fun C β ↦ L C β B) (by zfdef [hL])
    fun c k ↦ by
      obtain ⟨β, hβ, h⟩ := H.exists_locConst c k.unpair.1 k.unpair.2 hB
      rw [← Nat.pair_unpair k]
      exact ⟨β, hβ, (hL' c _ _ β hβ B).mpr h⟩
  obtain ⟨d, hd, hdδ⟩ := H.exists_enum hδ h0
  refine ⟨d, hd, fun l n y hy hR ↦ ?_⟩
  by_cases hyδ : Before δ y
  · obtain ⟨i, rfl⟩ := (hdδ y).mpr hyδ
    exact ⟨i, hy, hR⟩
  -- separate the early and the late points
  let c := l.filter fun z ↦ Before δ z
  let x := (l.filter fun z ↦ ¬ Before δ z).dedup
  have hc (z) : z ∈ c ↔ z ∈ l ∧ Before δ z := by simp [c]
  have hx (z) : z ∈ x ↔ z ∈ l ∧ ¬ Before δ z := by simp [x]
  obtain ⟨s, hs⟩ := exists_pattern (d₀ 0) (l := l) (l' := x ++ c) fun z hz ↦ by
    rw [List.mem_append, hx, hc]
    tauto
  -- the pattern of the tuple with an additional first member
  obtain ⟨s', hs'⟩ : ∃ s', ∀ z, pattern (d₀ 0) s' (z :: x ++ c) = z :: l := by
    refine ⟨encode (0 :: (((decode s : Option (List ℕ)).getD []).map (· + 1))), fun z ↦ ?_⟩
    rw [← hs]
    simp [pattern, Function.comp_def]
  obtain ⟨γ, hγ, hcγ, h⟩ := hδL c fun z hz ↦ ((hc z).mp hz).2
  obtain ⟨β, hβ, h⟩ := h (Nat.pair (x.length + 1) (Nat.pair s' n))
  have hβ1 := mem_aleph1_trans hβ hδ
  have hspot : Spot (x.length + 1) β (y :: x) := by
    refine ⟨rfl, List.nodup_cons.mpr ⟨fun h ↦ hy ((hx y).mp h).1, List.nodup_dedup _⟩, ?_⟩
    rintro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · exact after_of_not_before hδ hβ hyδ
    · exact after_of_not_before hδ hβ ((hx z).mp hz).2
  obtain ⟨S, hS, hSx, hconst⟩ := (hL' c _ _ β hβ1 B).mp h _ hspot
  -- a new first member from an early stage
  obtain ⟨ε, hε, hβε, hγε⟩ : ∃ ε ∈ δ, β ∈ ε ∧ γ ∈ ε := by
    obtain ⟨β', hβ', hββ', -⟩ := hδT β hβ _ (H.admissible hβ1).full
    have hγ1 := mem_aleph1_trans hγ hδ
    obtain ⟨γ', hγ', hγγ', -⟩ := hδT γ hγ _ (H.admissible hγ1).full
    rcases lt_trichotomy_aleph1 hβ1 hγ1 with hc | hc | hc
    · exact ⟨γ', hγ', mem_trans_aleph1 (mem_aleph1_trans hγ' hδ) hc hγγ', hγγ'⟩
    · exact ⟨β', hβ', hββ', hc ▸ hββ'⟩
    · exact ⟨β', hβ', hββ', mem_trans_aleph1 (mem_aleph1_trans hβ' hδ) hc hββ'⟩
  have hε1 := mem_aleph1_trans hε hδ
  obtain ⟨α, hα, hεα, hαS⟩ := hδT ε hε _ (H.trees_mono hε1 hβε (hS.tree 0))
  have hα1 := mem_aleph1_trans hα hδ
  let y' : Pt (points V U) := ⟨pset U α, H.pset_mem hα1⟩
  have hy'δ : Before δ y' := ⟨α, hα, rfl⟩
  have hy'l : y' ∉ l := fun h ↦ by
    obtain ⟨ξ, hξ, h⟩ := hcγ y' ((hc y').mpr ⟨h, hy'δ⟩)
    have hγ1 := mem_aleph1_trans hγ hδ
    have he := H.pset_injective hα1 (mem_aleph1_trans hξ hγ1) h
    have h₁ : α ∈ ε := mem_trans_aleph1 hε1 (he ▸ hξ) hγε
    exact ZFSet.mem_asymm h₁ hεα
  obtain ⟨i, hi⟩ := (hdδ y').mpr hy'δ
  refine ⟨i, hi ▸ hy'l, hi ▸ ?_⟩
  have hspot' : Spot (x.length + 1) β (y' :: x) := by
    refine ⟨rfl, List.nodup_cons.mpr ⟨fun h ↦ hy'l ((hx y').mp h).1, List.nodup_dedup _⟩, ?_⟩
    rintro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · exact ⟨α, hα1, mem_trans_aleph1 hα1 hβε hεα, rfl⟩
    · exact after_of_not_before hδ hβ ((hx z).mp hz).2
  have hSx' : Within S (y' :: x) := fun i z hz ↦ by
    rcases i with _ | i
    · obtain rfl : y' = z := by simpa using hz
      exact hαS
    · exact hSx (i + 1) z (by simpa using hz)
  have := hconst _ hspot' hSx'
  beta_reduce at this
  rw [hBR, hBR] at this
  simp only [Nat.unpair_pair, hs'] at this
  exact this.mpr hR

/-- **The Borel tests of the ground model form a class of tests.** -/
theorem testClass : TopologyByExample.EightModels.Trees.TestClass (Tests V (points V U))
    (Seqs V (points V U)) := EightModels.testClass H.isSpace_points H.sectionProperty

end IsSystem

end TopologyByExample.Forcing.EightModels
