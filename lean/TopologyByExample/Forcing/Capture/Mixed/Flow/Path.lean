/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Flow.Scheme
public import TopologyByExample.Forcing.Internal.Reachability

/-!
# An internal description of the finite choices

Reachability gives one set coding all finite stages of the
construction. Its recursion equation suffices for induction on
the natural number labelling a stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFlow

open TransitiveModel CaptureMixed

open CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {G J : Set ZFSet.{u}}
  {A C D F H I K L S T X Y Z a b c d e f i j k l p q r s t u v w x y z α β γ δ κ : ZFSet.{u}}
  {U : ℕ → ForcingPoset V} {B : ℕ → ZFSet.{u} → ZFSet.{u}}
  {E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} {m n : ℕ}

/-- A numbered state. -/
def At (S : ZFSet.{u}) (n : ℕ) (x p : ZFSet.{u}) :=
  triple (zfNat n) x p ∈ S

/-- The internal relation of taking one step, using two stored tables. -/
def Edge (P : ForcingPoset V) (X C F f u v : ZFSet.{u}) :=
  ∃ i ∈ ZFSet.omega, ∃ x ∈ X, ∃ p ∈ P.P, ∃ y ∈ X, ∃ q ∈ P.P,
    u = triple i x p ∧ v = triple (insert i i) y q ∧
    triple i x y ∈ F ∧ triple (insert i i) y q ∈ C ∧ P.Le q p ∧
    ∀ z ∈ X, triple i x z ∈ F → apply f z ∈ apply f y →
      ¬∃ r ∈ P.P, triple (insert i i) z r ∈ C ∧ P.Compat q r

/-- Definability of the internal relation. -/
theorem def_edge (P : ForcingPoset V) (hx : X ∈ V) (hc : C ∈ V) (hf : F ∈ V) (hh : f ∈ V) :
    Definable2 V (Edge P X C F f) := by
  have hp := P.P_mem
  unfold Edge triple
  zfdef [definable_le P, def_compat P, CaptureIteration.apply_def (V := V),
    CaptureIteration.apply_internal (V := V)]

/-- Membership in the reached set at zero and successors. -/
structure Path (P : ForcingPoset V) (D X : ZFSet.{u}) (U : ℕ → ForcingPoset V)
    (B : ℕ → ZFSet.{u} → ZFSet.{u}) (E : ℕ → ZFSet.{u} → ZFSet.{u} → Prop)
    (a b f S : ZFSet.{u}) : Prop extends Scheme P D X U B E where
  /-- The starting label. -/
  label : a ∈ X
  /-- The starting choice. -/
  start : b ∈ B 0 a
  /-- The priority order on the possible next labels. -/
  rank : Ranking V X f
  /-- The set recording the choices belongs to the model. -/
  mem : S ∈ V
  /-- The initial entry is unique. -/
  zero : ∀ x p, At S 0 x p ↔ x = a ∧ p = b
  /-- Take one additional step. -/
  next : ∀ n y q, At S (n + 1) y q ↔
    ∃ x p, At S n x p ∧ Arrow P X B E f n x p y q

/-- Decode the internal relation as a step at a natural number. -/
theorem Scheme.edge (h : Scheme P D X U B E)
    (hc : ∀ n x p, triple (zfNat n) x p ∈ C ↔ x ∈ X ∧ p ∈ B n x)
    (hf : ∀ n x y, triple (zfNat n) x y ∈ F ↔ x ∈ X ∧ y ∈ X ∧ E n x y) :
    Edge P X C F f u v ↔ ∃ n x p y q,
      u = triple (zfNat n) x p ∧ v = triple (zfNat (n + 1)) y q ∧ Arrow P X B E f n x p y q := by
  constructor
  · rintro ⟨i, hi, x, hx, p, hp, y, hy, q, hq, rfl, rfl, he, hb, hl, ht⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    refine ⟨n, x, p, y, q, rfl, rfl, hx, hy, (hf _ _ _).mp he |>.2.2,
      ((hc (n + 1) _ _).mp hb).2, hl, ?_⟩
    rintro z hz hE ho ⟨r, hr, hh⟩
    exact ht z hz ((hf _ _ _).mpr ⟨hx, hz, hE⟩) ho
      ⟨_, (h.early _).sub ((h.value _ _ hz).sub hr), (hc (n + 1) _ _).mpr ⟨hz, hr⟩, hh⟩
  rintro ⟨n, x, p, y, q, rfl, rfl, hx, hy, he, hb, hl, ht⟩
  refine ⟨_, zfNat_mem_omega n, x, hx, _, hl.mem_right, y, hy, _, hl.mem_left, rfl, rfl,
    (hf _ _ _).mpr ⟨hx, hy, he⟩, (hc (n + 1) _ _).mpr ⟨hy, hb⟩, hl, ?_⟩
  rintro z hz hh ho ⟨r, -, hr, hv⟩
  exact ht z hz ((hf _ _ _).mp hh).2.2 ho ⟨_, ((hc (n + 1) _ _).mp hr).2, hv⟩

/-- An internal set of all reachable labelled conditions. -/
theorem Scheme.path (h : Scheme P D X U B E) (ha : a ∈ X) (hb : b ∈ B 0 a) :
    ∃ f S, Path P D X U B E a b f S := by
  obtain ⟨f, hr⟩ := ranking h.labels
  obtain ⟨C, hc, hc'⟩ := h.choices
  obtain ⟨F, hf, hf'⟩ := h.moves
  let A := ZFSet.prod ZFSet.omega (ZFSet.prod X P.P)
  have hm : A ∈ V := prod_mem omega_mem (prod_mem h.labels P.P_mem)
  have ht (n : ℕ) (x p) (hx : x ∈ X) (hp : p ∈ P.P) : triple (zfNat n) x p ∈ A :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, ZFSet.pair_mem_prod.mpr ⟨hx, hp⟩⟩
  have hz := ht 0 a b ha ((h.early _).sub ((h.value _ _ ha).sub hb))
  obtain ⟨S, hs, hsub, he⟩ := exists_reachable_mem hm hz (def_edge P h.labels hc hf hr.mem)
  have he' (v) : v ∈ S ↔ v = triple (zfNat 0) a b ∨ ∃ u ∈ S, Edge P X C F f u v := by
    refine ⟨fun h ↦ (he _ (hsub h)).mp h, ?_⟩
    rintro (rfl | ⟨u, hu, hv⟩)
    · exact (he _ hz).mpr (.inl rfl)
    obtain ⟨n, x, p, y, q, -, rfl, -, hy, -, -, hl, -⟩ := (h.edge hc' hf').mp hv
    exact (he _ (ht _ _ _ hy hl.mem_left)).mpr (.inr ⟨_, hu, hv⟩)
  refine ⟨f, S, h, ha, hb, hr, hs, fun x p ↦ ?_, fun n y q ↦ ?_⟩
  · rw [At, he']
    constructor
    · rintro (heq | ⟨_, _, hv⟩)
      · exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heq).2)
      obtain ⟨n, _, _, _, _, -, heq, -⟩ := (h.edge hc' hf').mp hv
      exact (Nat.zero_ne_add_one n (zfNat_injective (ZFSet.pair_inj.mp heq).1)).elim
    rintro ⟨rfl, rfl⟩
    exact .inl rfl
  rw [At, he']
  constructor
  · rintro (heq | ⟨_, hu, hv⟩)
    · exact (Nat.succ_ne_zero n (zfNat_injective (ZFSet.pair_inj.mp heq).1)).elim
    obtain ⟨m, x, p, z, r, rfl, heq, hv⟩ := (h.edge hc' hf').mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heq).2
    obtain rfl := Nat.succ.inj (zfNat_injective (ZFSet.pair_inj.mp heq).1)
    exact ⟨_, _, hu, hv⟩
  rintro ⟨x, p, hx, hv⟩
  exact .inr ⟨_, hx, (h.edge hc' hf').mpr ⟨_, _, _, _, _, rfl, rfl, hv⟩⟩

end TopologyByExample.Forcing.CaptureFlow
