/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.MathiasTasks
import TopologyByExample.Forcing.Mathias.Pieces

/-!
# Mathias forcing keeps systems which are hit by single points

Let the conditions of Mathias forcing force a set of countable ordinals to be unbounded for a dense
and countably compact system of neighbourhoods on `ω₁`. A point is a pure limit of a condition if
for each of its neighbourhoods the infinite part of every pure extension can be shrunk so that
members of the neighbourhood can always be put into the set.

Let a finite union of sets of the system be given, and suppose that all one-step extensions of a
condition have pure limits outside it. A subsequence of these limits converges to a point outside
the union, and a fusion shows that this point is a pure limit of a pure extension of the condition.
So the property that all pure extensions have pure extensions with such limits is decided by a pure
extension. It cannot fail at all extensions, since some extension puts a point outside the union
into the set. Hence every condition has a pure extension with such a limit. A fusion with infinite
sets from a countable elementary submodel, which treats countably many neighbourhoods of points
beyond the submodel, settles the set.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset Mathias

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D X Y s t x c : ZFSet.{u}}

/-- Every pure extension can meet every neighbourhood of the point
after a further shrinking of the infinite part. -/
private def Lim (V : Set ZFSet.{u}) [TransitiveModel V] (T A D t X x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ Y ∈ parts V ZFSet.omega, Y ⊆ X → MathiasHit V A D (Near T) t Y x n

private theorem Lim.mono (h : Lim V T A D t X x) (hYX : Y ⊆ X) : Lim V T A D t Y x :=
  fun n hn Z hZ hZY ↦ h n hn Z hZ fun _ h ↦ hYX (hZY h)

private theorem definable_lim (hT : T ∈ V) (hA : A ∈ V) (hD : D ∈ V) :
    Definable3 V (Lim V T A D) := by
  have hpu := definable_forcesHit (mathiasPoset V) hA hD (definable_near hT)
  have hw := omega_mem (M := V)
  have hI := parts_mem hw
  unfold Lim MathiasHit
  zfdef [hpu, dt_code (N := V) (.var 3) (.var 0)]

/-- **One-step extensions.** If all one-step extensions of a condition have pure limits outside a
finite union of sets of the system, then so does a pure extension of the condition. -/
private theorem exists_lim_of_snoc (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hD : IsFamily (mathiasPoset V) A D)
    (hc : c ∈ codes V) (hX : Cond V t X) (hi : ∀ k ∈ X, ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧
      Lim V T A D (snoc t k) (tail (snoc t k) X) x) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧ ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V T A D t Y x := by
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hI := parts_mem hw
  have htV := trans hF hX.seq
  have hXV := hX.mem
  have hl := definable_lim hT hA hD.mem
  have hnb := definable_nb hT
  have hsn : Definable2 V fun k v ↦ v = snoc t k :=
    ((PureDelta0.isSnoc 2 0 1).toDefinable2 (M := V) [t] (by simpa using htV)).of_iff
      fun _ _ ↦ Iff.rfl
  have hta : Definable3 V fun W v X ↦ W = tail v X := definable_eq_tail 0 1 2
  let R (k b : ZFSet.{u}) : Prop := k ∈ X ∧ ∃ v ∈ finSeqs ZFSet.omega.{u}, v = snoc t k ∧
    ∃ W ∈ parts V ZFSet.omega, W = tail v X ∧ Lim V T A D v W b
  have hR : Definable2 V R := by unfold R; zfdef [hsn, hta, hl]
  have hnode {k} (hk : k ∈ X) : Cond V (snoc t k) (tail (snoc t k) X) :=
    hX.node (.step .base hk (hX.above k hk))
  obtain ⟨x, hx, hcx, hlim⟩ := h.exists_cluster hcp hT hc hR fun i hi' ↦ by
    obtain ⟨k, hk, hik⟩ := hX.inf.2 i hi'
    obtain ⟨x, hx, hcx, hl⟩ := hi k hk
    exact ⟨k, hX.inf.1 hk, hik, x, hx, hcx, hk, _, (hnode hk).seq, rfl, _,
      Cond.mem_parts (hnode hk), rfl, hl⟩
  have hxV := trans hW hx
  -- the properties of `k` which give the neighbourhoods of `x`
  let G (n k : ZFSet.{u}) : Prop := ∃ b ∈ aleph1In V, R k b ∧ ∃ m ∈ ZFSet.omega.{u},
    ∀ y ∈ aleph1In V, Nb T b m y → Nb T x n y
  obtain ⟨Y, hY, hYX, hYG⟩ := exists_diagonal (G := G) (Cond.mem_parts hX)
    (by unfold G; zfdef [hR, hnb])
    (fun i j hij k ⟨b, hb, hR, m, hm, h'⟩ ↦ ⟨b, hb, hR, m, hm, fun y hy hby ↦
      h.nb_anti hij (h' y hy hby)⟩) fun n i hi ↦ by
      obtain ⟨k, hk, hik, b, hb, hR, m, hm⟩ := hlim n i hi
      exact ⟨k, hR.1, hik, b, hb, hR, _, zfNat_mem_omega m, fun y _ ↦ hm y⟩
  refine ⟨Y, hY, hYX, x, hx, hcx, fun n hn W hW' hWY ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨i, hi, hiG⟩ := hYG n
  obtain ⟨W₀, hW₀, hW₀i, hW₀W, hbd⟩ := exists_beyond (mem_nat_parts.mp hW').1
    (mem_nat_parts.mp hW').2 hi
  have hW₀X : W₀ ⊆ X := fun _ h ↦ hYX (hWY (hW₀W h))
  have hchild (k) (hk : k ∈ W₀) : ∀ B ∈ parts V ZFSet.omega, B ⊆ tail (snoc t k) W₀ →
      MathiasHit V A D (Near T) (snoc t k) B x (zfNat n) := by
    obtain ⟨b, -, ⟨-, _, -, rfl, _, -, rfl, hl⟩, m, hm, hbx⟩ :=
      hiG k (hWY (hW₀W hk)) (hbd k hk)
    intro B hB hBW
    obtain ⟨Z, hZ, hZB, hp⟩ := hl m hm B hB fun _ h ↦ tail_mono hW₀X (hBW h)
    exact ⟨Z, hZ, hZB, hp.wide fun _ hF h z hz ↦ hbx z ((mem_finSets.mp (hAs hF)).1 hz) (h z hz)⟩
  obtain ⟨B, hB, hBW, hp⟩ := MathiasHit.of_children hA hD (definable_near hT)
    hxV (trans hw hn) (hX.shrink hW₀ hW₀i hW₀X) hchild
  exact ⟨B, hB, fun _ h ↦ hW₀W (hBW h), hp⟩

private theorem exists_lim (h : IsDenseSystemIn V T) (hcp : IsCompactIn V T)
    (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V) (hA1 : ∀ F ∈ A, {x | x ∈ F}.encard ≤ 1)
    (hD : IsFamily (mathiasPoset V) A D)
    (hl : ∀ q ∈ (mathiasPoset V).P, LateFam T (mathiasPoset V) A D q) (hc : c ∈ codes V)
    (hX : Cond V s X) :
    ∃ Y ∈ parts V ZFSet.omega, Y ⊆ X ∧ ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V T A D s Y x := by
  have hW := aleph1In_mem (M := V)
  have hcV := trans codes_mem hc
  have hli := definable_lim hT hA hD.mem
  have hcov := definable_cov hT
  let Good (t Z : ZFSet.{u}) : Prop := ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ Lim V T A D t Z x
  refine exists_pure_of_children hX (R := Good) (by unfold Good; zfdef [hli, hcov])
    (fun ⟨x, hx, hcx, hl⟩ hYX ↦ ⟨x, hx, hcx, hl.mono hYX⟩) ?_
    (fun hY ↦ exists_lim_of_snoc h hcp hT hA hAs hD hc hY)
  intro u Y hY
  have hp := code_mem_P hY
  obtain ⟨r, -, hr, F, hF, hFc, hrF⟩ := hl _ hp _ hp (.refl hp) c hc
  obtain ⟨v, Z, hZ, rfl, hv, hZY⟩ := cond_of_le hY hr
  obtain ⟨x, hx, hcx, hFx⟩ := h.exists_point (hAs hF) (hA1 F hF) hc hFc
  refine ⟨v, Z, hv, hZ, hZY, x, hx, hcx, fun n hn W hW hWZ ↦ ⟨W, hW, fun _ h ↦ h, ?_⟩⟩
  exact (ForcesHit.of_mem (H := Near T) (x := x) (n := n) hD hF hrF
    (fun y hy ↦ hFx y hy ▸ h.2.1 x hx n hn)).mono
    (hZ.le_shrink (Cond.of_mem_parts hZ hW hWZ) hWZ)

/-- **Preservation.** Mathias forcing keeps systems which are hit by single points. -/
theorem isHitIn_mathias {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn 1 M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M.carrier) G) :
    IsHitIn 1 (M.extend _ hG).carrier T := by
  refine isHitIn_extend_of_late hG (proper_preserves_aleph1 M _ mathiasPoset_isProper hG) hT
    fun _ hA hAs hA1 _ hD hl _ hp ↦ settle_mathias h hT hA hD (definable_near hT)
      (fun hF h hw y hy ↦ hw y ((mem_finSets.mp (hAs hF)).1 hy) (h y hy)) ?_ hp
  intro t X hX
  have ht := trans (finSeqs_mem_of_mem (omega_mem (M := M.carrier))) hX.seq
  have hXV := hX.mem
  have hI := parts_mem (N := M.carrier) (omega_mem (M := M.carrier))
  have hpu := definable_forcesHit (mathiasPoset M.carrier) hA hD.mem (definable_near hT)
  refine hf.late_of_responses h ?_ ?_ fun c hc ↦ ?_
  · unfold MathiasHit
    zfdef [hpu, dt_code (.const ht) (.var 0)]
  · rintro _ _ _ _ ⟨Z, hZ, hZX, hp⟩ hw
    exact ⟨Z, hZ, hZX, hp.wide fun _ _ h z hz ↦ hw z (h z hz)⟩
  obtain ⟨Y, hY, hYX, x, hx, hcx, hw⟩ :=
    exists_lim h (h.isCompactIn_of_hit le_rfl hf) hT hA hAs hA1 hD hl hc hX
  refine ⟨x, hx, hcx, fun n hn ↦ ?_⟩
  obtain ⟨Z, hZ, hZY, hp⟩ := hw n hn Y hY fun _ h ↦ h
  exact ⟨Z, hZ, fun _ h ↦ hYX (hZY h), hp⟩

end TopologyByExample.Forcing.SubOstaszewski
