/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Definability.InductiveClosure
public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.CantorSpace.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The kernel of a system of attempts

A system of attempts in a transitive model `V` is a preordered set of approximations to an
object. Each approximation lists requirements which it meets, and entries which it treats as
fresh, of which it only knows finitely many digits. A run is a directed set of attempts, usually
outside `V`, which meets every requirement and whose fresh entries are reals outside `V`.

Delete an attempt if some requirement can only be met by deleted attempts, or if all remaining
stronger attempts agree about some fresh entry. This is an inductive definition in `V`. No member
of a run is deleted, since an entry on which all remaining attempts agree can be read in `V`.
Hence the remaining attempts contain a countable set in which every requirement can be met and
each fresh entry can be split. The run itself need not belong to `V`, and neither does the list of
those entries which are given exactly.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder

open Forcing Forcing.TransitiveModel

/-- Approximations with requirements and with partly known fresh entries. -/
structure Attempts (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The set of attempts. -/
  T : ZFSet.{u}
  mem : T ∈ V
  /-- The first attempt extends the second one. -/
  Le : ZFSet.{u} → ZFSet.{u} → Prop
  def_le : Definable2 V Le
  trans : ∀ a ∈ T, ∀ b ∈ T, ∀ c ∈ T, Le a b → Le b c → Le a c
  /-- The attempt in the second place meets the requirement in the first place. -/
  Req : ZFSet.{u} → ZFSet.{u} → Prop
  def_req : Definable2 V Req
  req_mono : ∀ n ∈ ZFSet.omega, ∀ a ∈ T, ∀ b ∈ T, Le a b → Req n b → Req n a
  /-- The attempt treats the entry in the second place as fresh. -/
  Fresh : ZFSet.{u} → ZFSet.{u} → Prop
  def_fresh : Definable2 V Fresh
  fresh_mono : ∀ j ∈ ZFSet.omega, ∀ a ∈ T, ∀ b ∈ T, Le a b → Fresh b j → Fresh a j
  /-- The attempt decides a digit of an entry: the last argument is a pair of a place and a
  digit. -/
  Ev : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  def_ev : Definable3 V Ev
  ev_mono : ∀ j ∈ ZFSet.omega, ∀ a ∈ T, ∀ b ∈ T, ∀ p, Le a b → Ev b j p → Ev a j p

namespace Attempts

variable {V : Set ZFSet.{u}} [TransitiveModel V] (A : Attempts V)
  {K S g W a b j σ : ZFSet.{u}}

/-- Two attempts disagree about a digit of the entry `j`. -/
def Clash (j a b : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ c ∈ zfNat 2, ∃ d ∈ zfNat 2, c ≠ d ∧
    A.Ev a j (ZFSet.pair n c) ∧ A.Ev b j (ZFSet.pair n d)

theorem def_clash : Definable3 V A.Clash := by
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have h := omega_mem (M := V)
  unfold Clash
  zfdef [A.def_ev]

/-- Within `K` every requirement can be met below each attempt, and every fresh entry splits. -/
def Good (K : ZFSet.{u}) : Prop :=
  ∀ a ∈ K, (∀ n ∈ ZFSet.omega, ∃ b ∈ K, A.Le b a ∧ A.Req n b) ∧
    ∀ j ∈ ZFSet.omega, A.Fresh a j → ∃ b ∈ K, ∃ c ∈ K, A.Le b a ∧ A.Le c a ∧ A.Clash j b c

/-- The value of an entry according to a set of attempts. -/
def value (g : Set ZFSet.{u}) (j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ a ∈ g, A.Ev a j p) (ZFSet.prod ZFSet.omega (zfNat 2))

/-- A directed set of attempts, not assumed to lie in the model, which meets every requirement
and whose fresh entries are not in the model. -/
structure Run (g : Set ZFSet.{u}) : Prop where
  sub : ∀ a ∈ g, a ∈ A.T
  dir : ∀ a ∈ g, ∀ b ∈ g, ∃ c ∈ g, A.Le c a ∧ A.Le c b
  meets : ∀ n ∈ ZFSet.omega, ∃ a ∈ g, A.Req n a
  total : ∀ a ∈ g, ∀ j ∈ ZFSet.omega, A.Fresh a j → ∀ n ∈ ZFSet.omega,
    ∃ c ∈ zfNat 2, ∃ b ∈ g, A.Ev b j (ZFSet.pair n c)
  fresh : ∀ a ∈ g, ∀ j ∈ ZFSet.omega, A.Fresh a j → A.value g j ∉ V

/-- The rule by which attempts are deleted. -/
def Rule (C a : ZFSet.{u}) : Prop :=
  (∃ n ∈ ZFSet.omega, ∀ b ∈ A.T, A.Le b a → A.Req n b → b ∈ C) ∨
    ∃ j ∈ ZFSet.omega, A.Fresh a j ∧ ∀ b ∈ A.T, ∀ c ∈ A.T, A.Le b a → A.Le c a →
      A.Clash j b c → b ∈ C ∨ c ∈ C

theorem def_rule : Definable2 V A.Rule := by
  have h := omega_mem (M := V)
  have hT := A.mem
  unfold Rule
  zfdef [A.def_le, A.def_req, A.def_fresh, A.def_clash]

/-- **The kernel.** All members of a run survive the deletions, and what survives is good. -/
theorem Run.kernel {g : Set ZFSet.{u}} (hg : A.Run g) :
    ∃ K ∈ V, K ⊆ A.T ∧ (∀ a ∈ g, a ∈ K) ∧ A.Good K := by
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hω := omega_mem (M := V)
  obtain ⟨B, hB⟩ := inductiveClosure A.mem A.def_rule
  have hout : ∀ a ∈ B, a ∉ g := by
    refine hB.ind (· ∉ g) fun C hC _ ih a haT hr hag ↦ ?_
    rcases hr with ⟨n, hn, h⟩ | ⟨j, hj, hf, h⟩
    · obtain ⟨b, hb, hbn⟩ := hg.meets n hn
      obtain ⟨c, hc, hca, hcb⟩ := hg.dir a hag b hb
      exact ih c (h c (hg.sub c hc) hca
        (A.req_mono n hn c (hg.sub c hc) b (hg.sub b hb) hcb hbn)) hc
    refine hg.fresh a hag j hj hf ?_
    have hD : Definable1 V fun p ↦ ∃ b ∈ A.T, A.Le b a ∧ b ∉ C ∧ A.Ev b j p := by
      have h₁ := A.mem
      have h₂ := TransitiveModel.trans A.mem haT
      have h₃ := TransitiveModel.trans hω hj
      zfdef [A.def_le, A.def_ev]
    have he : A.value g j =
        ZFSet.sep (fun p ↦ ∃ b ∈ A.T, A.Le b a ∧ b ∉ C ∧ A.Ev b j p)
          (ZFSet.prod ZFSet.omega (zfNat 2)) := by
      ext p
      rw [value, ZFSet.mem_sep, ZFSet.mem_sep]
      refine and_congr_right fun hp ↦ ⟨?_, ?_⟩
      · rintro ⟨b, hb, hev⟩
        obtain ⟨c, hc, hca, hcb⟩ := hg.dir a hag b hb
        exact ⟨c, hg.sub c hc, hca, fun h ↦ ih c h hc,
          A.ev_mono j hj c (hg.sub c hc) b (hg.sub b hb) p hcb hev⟩
      rintro ⟨b, hbT, hba, hbC, hev⟩
      obtain ⟨n, hn, d, hd, rfl⟩ := ZFSet.mem_prod.1 hp
      obtain ⟨d', hd', c, hc, hc'⟩ := hg.total a hag j hj hf n hn
      obtain ⟨e, he, hea, hec⟩ := hg.dir a hag c hc
      have hev' := A.ev_mono j hj e (hg.sub e he) c (hg.sub c hc) _ hec hc'
      by_cases hdd : d = d'
      · subst hdd
        exact ⟨e, he, hev'⟩
      rcases h b hbT e (hg.sub e he) hba hea ⟨n, hn, d, hd, d', hd', hdd, hev, hev'⟩ with h | h
      exacts [(hbC h).elim, (ih e h he).elim]
    rw [he]
    exact sep_mem_of_definable hD (prod_mem hω h2)
  have hK : ∀ {a}, a ∈ ZFSet.sep (· ∉ B) A.T ↔ a ∈ A.T ∧ a ∉ B := ZFSet.mem_sep
  refine ⟨ZFSet.sep (· ∉ B) A.T, ?_, ZFSet.sep_subset,
    fun a ha ↦ hK.2 ⟨hg.sub a ha, fun h ↦ hout a h ha⟩, fun a ha ↦ ?_⟩
  · have hb := hB.mem
    exact sep_mem_of_definable (by zfdef) A.mem
  obtain ⟨haT, haB⟩ := hK.1 ha
  have hr : ¬ A.Rule B a := fun h ↦ haB (hB.step B hB.mem (fun _ h ↦ h) a haT h)
  constructor
  · intro n hn
    by_contra h
    refine hr (Or.inl ⟨n, hn, fun b hb hba hbn ↦ ?_⟩)
    by_contra hbB
    exact h ⟨b, hK.2 ⟨hb, hbB⟩, hba, hbn⟩
  intro j hj hf
  by_contra h
  refine hr (Or.inr ⟨j, hj, hf, fun b hb c hc hba hca hbc ↦ ?_⟩)
  by_contra hn
  push Not at hn
  exact h ⟨b, hK.2 ⟨hb, hn.1⟩, c, hK.2 ⟨hc, hn.2⟩, hba, hca, hbc⟩

end Attempts

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder
