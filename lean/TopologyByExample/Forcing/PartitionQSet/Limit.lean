/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Moves

/-!
# The limit of the stages

The intersection of the conditions of a sequence of stages is a condition. It is generic over the
submodel, and it forces that the trees given by the tables of the tasks meet the line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ N C Ω B A e P le q p : ZFSet.{u}} {W : ZFSet.{u} → ZFSet.{u} → Prop} {w : Node} {ℓ : Line.{u}}

/-- A sequence of stages with its limit. -/
structure Run (V : Set ZFSet.{u}) [TransitiveModel V] (C Ω P le A e N : ZFSet.{u}) (ℓ : Line.{u})
    (D T l r : ℕ → ZFSet.{u}) (v : ℕ → Node) (K a G : ℕ → ZFSet.{u}) (E : ℕ → List ℕ)
    (q : ZFSet.{u}) : Prop where
  /-- Each step has a task. -/
  task : ∀ n, IsTask V C Ω P le N (D n) (T n) (l n)
  /-- Each step gives a stage of the fusion. -/
  stage : ∀ n, Stage C Ω P e N ℓ (r n) (v n) (K n) (a n) (famOf (G n))
  /-- Each stage treats the task of the preceding step. -/
  next : ∀ n, Next C Ω P A e N ℓ (D n) (T n) (l n) (r n) (v n) (K n) (G n)
    (r (n + 1)) (v (n + 1)) (K (n + 1)) (a (n + 1)) (G (n + 1)) (E (n + 1))
  /-- The limit belongs to the model. -/
  mem : q ∈ V
  /-- The limit is the intersection of the conditions. -/
  limit : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ n, s ∈ r n

namespace Run

variable {D T l r : ℕ → ZFSet.{u}} {v : ℕ → Node} {K a G : ℕ → ZFSet.{u}} {E : ℕ → List ℕ}
  {m n : ℕ} {s t : ZFSet.{u}} (R : Run V C Ω P le A e N ℓ D T l r v K a G E q)

include R

/-- The conditions decrease. -/
theorem anti : Antitone r := antitone_nat_of_succ_le fun n ↦ (R.next n).sub

/-- The tables decrease. -/
theorem table_anti : Antitone K := antitone_nat_of_succ_le fun n ↦ (R.next n).table

/-- The limit extends all conditions. -/
theorem sub (n : ℕ) : q ⊆ r n := fun s hs ↦ ((R.limit s).mp hs).2 n

/-- The nodes have at least the length given by their number. -/
theorem length (n : ℕ) : n ≤ (v n).length := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih => exact ih.trans_lt (R.next n).leads.lt

/-- The line leads from each node to all later ones. -/
theorem on (h : m ≤ n) : v m <+: v n ∧ On C ℓ (v m).length (v n) := by
  induction n, h using Nat.le_induction with
  | base => exact ⟨List.prefix_rfl, fun j x hj hx ↦
      absurd (List.getElem?_eq_some_iff.mp hx).1 (by omega)⟩
  | succ n _ ih =>
    have hl := (R.next n).leads
    exact ⟨ih.1.trans hl.above, ih.2.glue hl.on hl.above (.refl _ _)⟩

/-- The finite sets increase and contain the marks on the line. -/
theorem finite (n : ℕ) : E (n + 1) ⊆ E (n + 2) ∧
    ∀ j, (v (n + 1)).length ≤ j → j < (v (n + 2)).length → ℓ.num j ∈ E (n + 2) := by
  obtain ⟨u, s, hu, hw, hon, hl, hs⟩ := (R.next (n + 1)).leads.state
  obtain ⟨h1, h2⟩ := (R.next n).marks u s hu hw hon
  rw [hs, hl] at *
  exact ⟨h1, h2⟩

/-- All marks from some level on belong to the finite sets. -/
theorem marks (n : ℕ) : ∀ j, (v 1).length ≤ j → j < (v (n + 1)).length → ℓ.num j ∈ E (n + 1) := by
  induction n with
  | zero => intro j h1 h2; exact absurd h2 (by simpa using h1)
  | succ n ih =>
    intro j h1 h2
    rcases lt_or_ge j (v (n + 1)).length with h3 | h3
    · exact (R.finite n).1 (ih j h1 h3)
    · exact (R.finite n).2 j h3 h2

/-- The marks from some level on stay free. -/
theorem free {j : ℕ} (hj : (v 1).length ≤ j) (n : ℕ) : Free e (r n) (zfNat (ℓ.num j)) := by
  have h1 : j < (v (max n j + 1)).length := lt_of_lt_of_le (by omega) (R.length _)
  exact ((R.next (max n j)).treat.off _ (R.marks _ j hj h1)).mono (R.anti (by omega))

/-- The limit is a condition. -/
theorem limit_mem (S : RowCoding V B A e P W) (h : ArithModel V θ N) (hℓ : IsLine V C Ω B N ℓ)
    (hl : ∀ i ∈ N, i ∈ aleph1In V → ∃ n, l n = i) : q ∈ P := by
  refine S.mem_of_rows R.mem R.limit (fun n ↦ (R.stage n).cnd) R.anti h.model.height_mem ?_
    fun i hi ↦ ?_
  · filter_upwards [Filter.eventually_ge_atTop (ℓ.num (v 1).length)] with k hk hkB n
    obtain ⟨j, rfl⟩ := (hℓ.marks k).mp hkB
    exact R.free (hℓ.mono.le_iff_le.mp hk) n
  · obtain ⟨hiN, hi⟩ := ZFSet.mem_inter.mp hi
    obtain ⟨n, rfl⟩ := hl i hiN hi
    obtain ⟨K, hK, hn⟩ := (R.next n).treat.alm
    obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
    exact ⟨n + 1, (Filter.eventually_ge_atTop K).mono fun k hk hkA ↦ hn _ (zfNat_mem_omega k)
      (fun h ↦ not_lt.mpr hk (zfNat_mem_iff.mp h)) hkA⟩

/-- Extensions of the limit which are defined on the finite set have the node in the table. -/
theorem pair_mem (hs : s ∈ P) (hsq : s ⊆ q) (hf : Full e s (E (n + 1))) :
    ZFSet.pair s (nd (v (n + 1))) ∈ K (n + 1) :=
  (R.next n).treat.dcd s hs (fun _ h ↦ R.sub _ (hsq h)) hf

/-- The limit is generic over the submodel. -/
theorem generic (S : RowCoding V B A e P W) (h : ArithModel V θ N)
    (hP : Params N P A e) (hn : ∃ n, D n = t) (hs : s ∈ P)
    (hsq : s ⊆ q) : ∃ d ∈ t, d ∈ N ∧ ∃ s' ∈ P, s' ⊆ s ∧ s' ⊆ d := by
  obtain ⟨n, rfl⟩ := hn
  have hne := h.nonempty
  have hm := h.model
  have hω := h.omega
  have hC := hP.carrier
  have h1 := hP.seqs
  have h2 := hP.code
  have h3 := h.nat 1
  have h4 := h.nat 2
  obtain ⟨m, hF⟩ := setOf_subset.{u} (E (n + 1))
  obtain ⟨s', hs', hss, hf⟩ := exists_full S hs (E (n + 1))
  have hcl : ClosedSections N P [P, powersetIn V ZFSet.omega,
      powersetIn V ZFSet.omega] fun ν ↦ Corner P e (ν 1) (ν 2) (ν 3) (ν 0) := by
    intro xs hxs
    obtain _ | ⟨⟨hx, -⟩, _ | ⟨⟨hy, -⟩, _ | ⟨⟨hz, -⟩, _ | _⟩⟩⟩ := hxs
    rename_i x y z
    have := sep_mem_model hm hC (R := fun q ↦ (∀ z ∈ q, z ∈ x) ∧ (∀ k ∈ y, ¬Free e q k) ∧
      ∀ s ∈ P, (∀ z ∈ s, z ∈ x) → (∀ k ∈ y, ¬Free e s k ∧ ((k ∈ z → Has e s k (zfNat 1))
        ∧ (Has e s k (zfNat 1) → k ∈ z))) → ∀ z ∈ s, z ∈ q) (by unfold Free Has; bdef hne)
    convert this using 1
    ext q
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ?_
    change Corner P e x y z q ↔ _
    exact ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨fun _ h ↦ h1 h, h2, fun s hs hsx h _ h' ↦ h3 s hs (fun _ h ↦ hsx _ h)
      (fun k hk ↦ ⟨(h k hk).1, iff_def.mpr (h k hk).2⟩) h'⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨fun _ h ↦ h1 _ h,
        h2, fun s hs hsx h _ h' ↦ h3 s hs (fun _ h ↦ hsx h)
          (fun k hk ↦ ⟨(h k hk).1, iff_def.mp (h k hk).2⟩) _ h'⟩⟩
  obtain ⟨d, hdN, hd, h5, h6, h7⟩ := S.exists_corner_mem hm hcl (R.stage (n + 1)).cnd
    (R.stage (n + 1)).mem (setOf_mem _) hF (fun k hk ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hk)
      exact (R.next n).treat.off k (zfNat_mem_natSet.mp hk)) hs'
    (fun _ h ↦ R.sub _ (hsq (hss h))) fun k hk ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hk)
      exact hf k (zfNat_mem_natSet.mp hk)
  exact ⟨d, (R.next n).treat.dense d hd _ ((R.next n).treat.dcd d hd h6 fun k hk ↦
    h7 _ (zfNat_mem_natSet.mpr hk)), hdN, s', hs', hss, h5⟩

end Run

end TopologyByExample.Forcing.PartitionQSet
