/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Model

/-!
# Two views of an elementary submodel

An isomorphism fixing the order fixes the parameters carried by every condition.
It transfers finite supports and the topologies on them, and acts on entries
of conditions by applying the isomorphism to each tuple. The identity gives
the first view of the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L h θ F G v f g C U W x y p q D α i : ZFSet.{u}}

/-- An isomorphism carrying the order and its parameters to themselves. -/
structure Side (V : Set ZFSet.{u}) [TransitiveModel V] (I J θ K L h : ZFSet.{u}) : Prop
    extends IsoPair V θ K L h where
  /-- The source has the parameters. -/
  source : Context V I J θ K
  /-- The target has the parameters. -/
  target : Context V I J θ L
  /-- The indices are preserved as a set. -/
  indices : apply h I = I
  /-- The ideal is preserved. -/
  ideal : apply h J = J
  /-- The set of full tuples is preserved. -/
  points : apply h (tuples V I) = tuples V I
  /-- The table of topologies is preserved. -/
  topology : apply h (topologies V I) = topologies V I
  /-- The finite subsets are preserved. -/
  finite : apply h (finSubsetsIn V I) = finSubsetsIn V I
  /-- The set of conditions is preserved. -/
  conditions : apply h (conds V I J) = conds V I J
  /-- The order on conditions is preserved. -/
  order : apply h (ZFSet.pairSep Below (conds V I J) (conds V I J)) =
    ZFSet.pairSep Below (conds V I J) (conds V I J)

theorem Ideal.side (H : Ideal V I J) (e : IsoPair V θ K L h)
    (hP : H.poset.P ∈ K) (hl : H.poset.le ∈ K) (heP : apply h H.poset.P = H.poset.P)
    (hel : apply h H.poset.le = H.poset.le) (hp : p ∈ H.poset.P) (hk : p ∈ K) :
    Side V I J θ K L h := by
  have hq : apply h p ∈ H.poset.P := heP ▸ (e.mem_iff hk hP).mp hp
  have M := H.context e.model₁ hP hl hp hk
  have N := H.context e.model₂ (heP ▸ e.image hP) (hel ▸ e.image hl) hq (e.image hk)
  have hpar : apply h (pars V I J) = pars V I J := by
    have hc := H.cond_iff.mp hp
    have hq' := H.cond_iff.mp hq
    obtain ⟨ha, hn, hs, hb, ht, hg⟩ := components e.model₁ hc hk
    have he : apply h p = ZFSet.pair (apply h (fst p)) (apply h (pars V I J)) := by
      conv_lhs => rw [hc.eq]
      conv_rhs => lhs; arg 2; rw [hc.eq]
      unfold pack
      rw [fst_pair, e.map_pair (M.pair (M.pair ha (M.pair hn hs)) (M.pair hb ht)) hg]
    exact (ZFSet.pair_inj.mp (he.symm.trans hq'.eq)).2
  have ha := M.pair M.indices M.ideal
  have hb := M.pair M.points M.topology
  have hc := M.pair M.finite M.functions
  have hd := M.pair M.parts M.families
  unfold pars at hpar
  rw [e.map_pair (M.pair ha hb) (M.pair hc hd), e.map_pair ha hb, e.map_pair hc hd,
    e.map_pair M.indices M.ideal, e.map_pair M.points M.topology, e.map_pair M.finite M.functions]
    at hpar
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp hpar
  obtain ⟨h₁, h₃⟩ := ZFSet.pair_inj.mp h₁
  exact ⟨e, M, N, (ZFSet.pair_inj.mp h₁).1, (ZFSet.pair_inj.mp h₁).2,
    (ZFSet.pair_inj.mp h₃).1, (ZFSet.pair_inj.mp h₃).2,
    (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h₂).1).1, heP, hel⟩

theorem Context.identity (M : Context V I J θ K) :
    ∃ h, Side V I J θ K K h ∧ ∀ x ∈ K, apply h x = x := by
  obtain ⟨h, e, he⟩ := IsoPair.refl M.mem M.regular M.large M.elem
  exact ⟨h, ⟨e, M, M, he _ M.indices, he _ M.ideal, he _ M.points, he _ M.topology,
    he _ M.finite, he _ M.conditions, he _ M.order⟩, he⟩

namespace Side

variable (S : Side V I J θ K L h)
include S

theorem mem_fixed (hx : x ∈ K) (hy : y ∈ K) (he : apply h y = y) :
    apply h x ∈ y ↔ x ∈ y := by
  have h := S.mem_iff hx hy
  rw [he] at h
  exact h.symm

theorem subset (hx : x ∈ K) (hy : y ∈ K) : apply h x ⊆ apply h y ↔ x ⊆ y :=
  (S.transfer_list (PureDelta0.subset 0 1) [x, y] (by simp [hx, hy]) hx).symm

theorem map_set (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K) :
    apply h v ∈ finSubsetsIn V I :=
  (S.mem_fixed hk S.source.finite S.finite).mpr hv

theorem map_opens (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K) :
    apply h (opens V I v) = opens V I (apply h v) := by
  have ho := S.source.opens_model hv hk
  have hi := S.source.trans S.source.indices
  have hm := (S.mem_fixed (S.source.pair hk ho) S.source.topology S.topology).mpr
    ((mem_topologies hi).mpr ⟨hv, rfl⟩)
  rw [S.map_pair hk ho] at hm
  exact ((mem_topologies hi).mp hm).2

theorem open_iff (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K) (hu : U ∈ K) :
    apply h U ∈ opens V I (apply h v) ↔ U ∈ opens V I v := by
  rw [← S.map_opens hv hk, ← S.mem_iff hu (S.source.opens_model hv hk)]

theorem open_map (hU : U ∈ opens V I v) (hv : v ∈ finSubsetsIn V I) (hk : v ∈ K) (hu : U ∈ K) :
    apply h U ∈ opens V I (apply h v) := (S.open_iff hv hk hu).mpr hU

theorem tuple (hx : x ∈ tuples V I) (hk : x ∈ K) : apply h x ∈ tuples V I :=
  (S.mem_fixed hk S.source.points S.points).mpr hx

theorem small (hf : F ∈ J) (hk : F ∈ K) : apply h F ∈ J :=
  (S.mem_fixed hk S.source.ideal S.ideal).mpr hf

theorem condition (H : Ideal V I J) (hp : Cond V I J p) (hk : p ∈ K) :
    Cond V I J (apply h p) :=
  H.cond_iff.mp ((S.mem_fixed hk S.source.conditions S.conditions).mpr (H.cond_iff.mpr hp))

theorem le_iff (H : Ideal V I J) (hq : q ∈ K) (hp : p ∈ K) :
    H.poset.Le (apply h q) (apply h p) ↔ H.poset.Le q p := by
  have h' := S.mem_fixed (S.source.pair hq hp) S.source.order S.order
  rw [S.map_pair hq hp] at h'
  exact h'

theorem project (hp : Cond V I J p) (hk : p ∈ K) :
    active (apply h p) = apply h (active p) ∧ len (apply h p) = len p ∧
    seq (apply h p) = apply h (seq p) ∧ commits (apply h p) = apply h (commits p) ∧
    keep (apply h p) = apply h (keep p) := by
  obtain ⟨ha, hn, hs, hb, ht, hg⟩ := components S.model₁ hp hk
  have hl := S.fix hn (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hp.ord)
  have M := S.source
  have he : apply h p = ZFSet.pair
      (ZFSet.pair (ZFSet.pair (apply h (active p)) (ZFSet.pair (len p) (apply h (seq p))))
        (ZFSet.pair (apply h (commits p)) (apply h (keep p)))) (apply h (pars V I J)) := by
    conv_lhs => rw [hp.eq]
    unfold pack
    rw [S.map_pair (M.pair (M.pair ha (M.pair hn hs)) (M.pair hb ht)) hg,
      S.map_pair (M.pair ha (M.pair hn hs)) (M.pair hb ht), S.map_pair ha (M.pair hn hs),
      S.map_pair hn hs, S.map_pair hb ht, hl]
  rw [he]
  simp only [active, len, seq, commits, keep, fst_pair, snd_pair, and_self]

theorem entry (H : Ideal V I J) (hp : Cond V I J p) (hk : p ∈ K) (hα : α ∈ len p) :
    apply (seq (apply h p)) α = apply h (apply (seq p) α) := by
  obtain ⟨-, hn, hs, -⟩ := components S.model₁ hp hk
  have ha := S.source.countable_subset hn (isCountableIn_of_mem_aleph1In hp.ord) hα
  have he := S.fix ha (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In (hp.ordinal hα))
  have hx := S.source.point hp hk hα
  have hm := (S.mem_iff (S.source.pair ha hx) hs).mp
    (pair_apply_mem (isFunction_of_isFunc hp.func) ((dom_eq_of_isFunc hp.func).symm ▸ hα))
  rw [S.map_pair ha hx, he, ← (S.project hp hk).2.2.1] at hm
  exact apply_eq_of_mem (isFunction_of_isFunc (S.condition H hp hk).func) hm

end Side

end TopologyByExample.Forcing.CompactPoints.Joint
