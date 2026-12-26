/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OneSidedCoding.LineRun
public import TopologyByExample.Forcing.OneSidedCoding.Rows
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# The limit of the stages for the one-sided coding

The intersection of the conditions of a sequence of stages is a condition, which is generic over the
submodel. The marks of the line stay free, and on each earlier set of the almost disjoint family
some condition of the sequence is already defined almost everywhere. The proofs follow
`PartitionQSet/Limit.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedLines

open TransitiveModel PartitionTight PartitionQSet Encodable PPointLimit PartitionForcing
  ProperIteration
open BoundedQSet (Has Free IsCode IsTower Open Corner Ev ev_iff not_free definable_free
  empty_mem_two one_mem_two Free.mono Has.mono)
open OneSidedCoding (Setting Cnd codeLe codePoset codePoset_le codeP_subset fr_iff mem_codeP
  pair_mem_codeLe)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N C Ω B A e Y q p : ZFSet.{u}} {w : Node}
  {ℓ : Line.{u}}

/-- The intersection of a decreasing sequence of conditions is a condition if almost all members of
the row `δ` of `B` stay free, and the function is defined almost everywhere on earlier rows. -/
theorem limit_mem (S : Setting V B A e Y) {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V)
    {r : ℕ → ZFSet.{u}} (hqV : q ∈ V) (hq : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ n, s ∈ r n)
    (hr : ∀ n, r n ∈ Cnd V B A e Y) (hanti : Antitone r)
    (hfree : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair δ (zfNat k) ∈ B → ∀ n, Free e (r n) (zfNat k))
    (hdec : ∀ l ∈ δ, ∃ n, Alm A e l (r n)) : q ∈ Cnd V B A e Y := by
  have ho := isOrdinal_aleph1In (M := V)
  have hqr n : q ⊆ r n := fun s hs ↦ ((hq s).mp hs).2 n
  have hhas {k c} (h : Has e q k c) : ∃ n, Has e (r n) k c := by
    obtain ⟨s, hs, hse, hn⟩ := h
    by_contra! h
    exact hn ((hq s).mpr ⟨hs, fun i ↦ by_contra fun hi ↦ h i ⟨s, hs, hse, hi⟩⟩)
  have hboth k (hk : k ∈ ZFSet.omega) : ¬(Has e q k ∅ ∧ Has e q k (zfNat 1)) := by
    rintro ⟨h₀, h₁⟩
    obtain ⟨i, h₀⟩ := hhas h₀
    obtain ⟨i', h₁⟩ := hhas h₁
    exact S.single (hr (max i i')) hk (h₀.mono (hanti (le_max_left _ _)))
      (h₁.mono (hanti (le_max_right _ _)))
  have hqfree : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair δ (zfNat k) ∈ B → Free e q (zfNat k) := by
    filter_upwards [hfree] with k hk hkB c hc h
    obtain ⟨n, h⟩ := hhas h
    exact hk hkB n c hc h
  refine S.mem_iff.mpr ⟨hqV, fun s hs ↦ ((hq s).mp hs).1, fun s hs hn ↦ ?_, hboth,
    ⟨δ, hδ, ev_iff.mpr hqfree⟩, fun l hl ↦ ?_⟩
  · obtain ⟨i, hi⟩ : ∃ i, s ∉ r i := by
      by_contra! h
      exact hn ((hq s).mpr ⟨hs, h⟩)
    exact (S.mem_iff.mp (hr i)).2.2.1 s hs hi
  rcases (ho.mem hl).mem_trichotomous (ho.mem hδ) with hlδ | hlδ
  · obtain ⟨n, K, hK, hn⟩ := hdec l hlδ
    obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
    have hv (k : ℕ) (hk : K ≤ k) (hkA : ZFSet.pair l (zfNat k) ∈ A) := not_free.mp (hn _
      (zfNat_mem_omega k) (fun h ↦ absurd (zfNat_mem_iff.mp h) (by omega)) hkA)
    refine ⟨fun hy ↦ ev_iff.mpr ?_, fun hy ↦ fr_iff.mpr ?_⟩
    · filter_upwards [Filter.eventually_ge_atTop K, S.no_ones (hr n) hl hy] with k h₁ h₂ hkA h
      exact hboth _ (zfNat_mem_omega k) ⟨((hv k h₁ hkA).resolve_right (h₂ hkA)).mono (hqr n), h⟩
    · refine ((S.not_zeros (hr n) hl hy).and_eventually (Filter.eventually_ge_atTop K)).mono
        fun k ⟨⟨hkA, h₀⟩, h₁⟩ ↦ ⟨hkA, fun h ↦ hboth _ (zfNat_mem_omega k)
          ⟨h, ((hv k h₁ hkA).resolve_left h₀).mono (hqr n)⟩⟩
  · have hrow : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ B →
        ZFSet.pair δ (zfNat k) ∈ B := by
      rcases hlδ with rfl | hlδ
      · exact .of_forall fun _ h ↦ h
      · exact ev_iff.mp (S.tower.1 l hl δ hlδ)
    have key : ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → Free e q (zfNat k) := by
      filter_upwards [hrow, ev_iff.mp (S.tower.2.1 l hl), hqfree] with k h₁ h₂ h₃ hkA
      exact h₃ (h₁ (h₂ hkA))
    refine ⟨fun _ ↦ ev_iff.mpr (key.mono fun k h hkA ↦ h hkA _ one_mem_two), fun _ ↦ fr_iff.mpr
      (((fr_iff (P := fun k ↦ ZFSet.pair l k ∈ A) |>.mp
        (S.tower.2.2.2.1 l hl)).and_eventually key).mono fun k ⟨hkA, h⟩ ↦
        ⟨hkA, h hkA _ empty_mem_two⟩)⟩

/-- A sequence of stages with its limit. -/
structure Run (V : Set ZFSet.{u}) [TransitiveModel V] (C Ω B A e Y N : ZFSet.{u}) (ℓ : Line.{u})
    (D T l r : ℕ → ZFSet.{u}) (v : ℕ → Node) (K a G : ℕ → ZFSet.{u}) (E : ℕ → List ℕ)
    (q : ZFSet.{u}) : Prop where
  /-- Each step has a task. -/
  task : ∀ n, IsTask V C Ω B A e Y N (D n) (T n) (l n)
  /-- Each step gives a stage of the fusion. -/
  stage : ∀ n, Stage C Ω (Cnd V B A e Y) e N ℓ (r n) (v n) (K n) (a n) (famOf (G n))
  /-- Each stage treats the task of the preceding step. -/
  next : ∀ n, Next C Ω (Cnd V B A e Y) A e N ℓ (D n) (T n) (l n) (r n) (v n) (K n) (G n)
    (r (n + 1)) (v (n + 1)) (K (n + 1)) (a (n + 1)) (G (n + 1)) (E (n + 1))
  /-- The limit belongs to the model. -/
  mem : q ∈ V
  /-- The limit is the intersection of the conditions. -/
  limit : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ n, s ∈ r n

namespace Run

variable {D T l r : ℕ → ZFSet.{u}} {v : ℕ → Node} {K a G : ℕ → ZFSet.{u}} {E : ℕ → List ℕ}
  {m n : ℕ} {s t : ZFSet.{u}} (R : Run V C Ω B A e Y N ℓ D T l r v K a G E q)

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
theorem limit_mem (S : Setting V B A e Y) (h : ArithModel V θ N) (hℓ : IsLine V C Ω B N ℓ)
    (hl : ∀ i ∈ N, i ∈ aleph1In V → ∃ n, l n = i) : q ∈ Cnd V B A e Y := by
  refine OneSidedLines.limit_mem S h.model.height_mem R.mem R.limit (fun n ↦ (R.stage n).cnd)
    R.anti ?_ fun i hi ↦ ?_
  · filter_upwards [Filter.eventually_ge_atTop (ℓ.num (v 1).length)] with k hk hkB n
    obtain ⟨j, rfl⟩ := (hℓ.marks k).mp hkB
    exact R.free (hℓ.mono.le_iff_le.mp hk) n
  · obtain ⟨hiN, hi⟩ := ZFSet.mem_inter.mp hi
    obtain ⟨n, rfl⟩ := hl i hiN hi
    exact ⟨n + 1, (R.next n).treat.alm⟩

/-- Extensions of the limit which are defined on the finite set have the node in the table. -/
theorem pair_mem (hs : s ∈ Cnd V B A e Y) (hsq : s ⊆ q) (hf : Full e s (E (n + 1))) :
    ZFSet.pair s (nd (v (n + 1))) ∈ K (n + 1) :=
  (R.next n).treat.dcd s hs (fun _ h ↦ R.sub _ (hsq h)) hf

/-- The limit is generic over the submodel. -/
theorem generic (S : Setting V B A e Y) (h : ArithModel V θ N)
    (hP : Params N (Cnd V B A e Y) A e) (hn : ∃ n, D n = t) (hs : s ∈ Cnd V B A e Y)
    (hsq : s ⊆ q) : ∃ d ∈ t, d ∈ N ∧ ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ s' ⊆ d := by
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
  have hcl : ClosedSections N (Cnd V B A e Y) [Cnd V B A e Y, powersetIn V ZFSet.omega,
      powersetIn V ZFSet.omega] fun ν ↦ Corner (Cnd V B A e Y) e (ν 1) (ν 2) (ν 3) (ν 0) := by
    intro xs hxs
    obtain _ | ⟨⟨hx, -⟩, _ | ⟨⟨hy, -⟩, _ | ⟨⟨hz, -⟩, _ | _⟩⟩⟩ := hxs
    rename_i x y z
    have := sep_mem_model hm hC (R := fun q ↦ (∀ z ∈ q, z ∈ x) ∧ (∀ k ∈ y, ¬Free e q k) ∧
      ∀ s ∈ Cnd V B A e Y, (∀ z ∈ s, z ∈ x) → (∀ k ∈ y, ¬Free e s k ∧ ((k ∈ z → Has e s k (zfNat 1))
        ∧ (Has e s k (zfNat 1) → k ∈ z))) → ∀ z ∈ s, z ∈ q) (by unfold Free Has; bdef hne)
    convert this using 1
    ext q
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ?_
    change Corner (Cnd V B A e Y) e x y z q ↔ _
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

end TopologyByExample.Forcing.OneSidedLines
