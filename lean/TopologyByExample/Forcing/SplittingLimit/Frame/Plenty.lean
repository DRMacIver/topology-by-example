/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Events
import TopologyByExample.Forcing.SplittingLimit.Sequence

/-!
# Arbitrarily many separated rows at a limit point

Choose distinct projected points in a fixed neighbourhood. For each finite list a common
condition in the trace forces all the hits and all the separations, and classifies each
row of the list as pinned or fresh.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R θ K g p t a n U : ZFSet.{u}}

theorem Derived.infinite_slice {D} (hd : Derived V a D t) (ha : a ∈ V)
    (hs : ∀ x ∈ D, x ⊆ a) (ht : t ⊆ a) (hu : U ∈ basic V a) (hh : Hits t U) :
    {x | x ∈ D ∧ Hits x U}.Infinite := by
  intro hf
  obtain ⟨W, hW, h₁, h₂, h₃⟩ := refine_away ha ht hu hh hf fun x hx ↦ hs x hx.1
  obtain ⟨y, hy, hn, hhit⟩ := hd W hW h₁
  exact hn (h₃ y ⟨hy, h₂ y hhit⟩ hhit)

namespace Frame

private def Chosen (P : ForcingPoset V) (H J R U p i : ZFSet.{u}) : Prop :=
  Valid P H J R p i ∧ Fixes P R p i U ∧ (Pinned P R p i ∨ Fresh P R p i)

private theorem Chosen.mono {q i} (h : Chosen P H J R U p i) (hl : P.Le q p) :
    Chosen P H J R U q i :=
  ⟨h.1.mono hl, h.2.1.mono hl, h.2.2.imp (·.mono hl) (·.mono hl)⟩

private theorem large_of_list (n : ℕ) {i : ℕ → ZFSet.{u}} (hi : ∀ m, i m ∈ aleph1In V)
    (hc : ∀ m < n, Chosen P H J R U p (i m))
    (hs : ∀ m < n, ∀ l < n, l ≠ m → Apart P R p (i m) (i l)) :
    Large P H J R U (zfNat n) p := by
  let X := (fun m ↦ ZFSet.pair (zfNat m) (i m)) '' {m | m < n}
  have hf : X.Finite := (Set.finite_lt_nat n).image _
  have hsub : ∀ x ∈ X, x ∈ ZFSet.prod ZFSet.omega (aleph1In V) := by
    rintro _ ⟨m, _, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hi m⟩
  have hv := prod_mem (omega_mem (M := V)) aleph1In_mem
  obtain ⟨f, hfv, hff, he⟩ := exists_isFiniteIn_of_finite hf fun x hx ↦ trans hv (hsub x hx)
  refine ⟨f, (mem_finSubsetsIn hv).mpr ⟨hfv, fun x hx ↦ hsub x ((he x).mp hx), hff⟩, ?_⟩
  intro m hm
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hm)
  have hm' := zfNat_mem_iff.mp hm
  obtain ⟨h₁, h₂, h₃⟩ := hc m hm'
  refine ⟨i m, hi m, (he _).mpr ⟨m, hm', rfl⟩, h₁, h₂, h₃, ?_⟩
  intro l _ j _ hne hx
  obtain ⟨l', hl', hh⟩ := (he _).mp hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hh
  exact hs m hm' l' hl' fun h ↦ hne (congrArg zfNat h)

variable (h : Frame H J P R θ K) (hg : Trace P K g)

include h hg

private theorem choose_row {i} (hi : i ∈ Model.height V K)
    (hu : U ∈ basic V (Model.height V K))
    (hr : readRow (Model.height V K) g R i ∈ apply H (Model.height V K))
    (hh : Hits (readRow (Model.height V K) g R i) U) :
    ∃ p ∈ g, Chosen P H J R U p i := by
  obtain ⟨r, hr, hv⟩ := (h.trace_valid hg hi).mp hr
  obtain ⟨s, hs, hf⟩ := (h.trace_hits hg hi hu).mp hh
  obtain ⟨t, ht, hc⟩ := h.trace_classifies hg (ZFSet.mem_inter.mp hi).1
  obtain ⟨u, hu, hur, hus⟩ := hg.dir _ hr _ hs
  obtain ⟨p, hp, hpu, hpt⟩ := hg.dir _ hu _ ht
  exact ⟨p, hp, hv.mono (hpu.trans hur), hf.mono (hpu.trans hus),
    hc.imp (·.mono hpt) (·.mono hpt)⟩

/-- Every neighbourhood of a derived point admits arbitrarily many separated rows. -/
theorem trace_large (ht : t ∈ apply H (Model.height V K))
    (hd : Derived V (Model.height V K) (readPoints H (Model.height V K) g R) t)
    (hu : U ∈ basic V (Model.height V K)) (hh : Hits t U) (hn : n ∈ ZFSet.omega) :
    ∃ p ∈ g, Large P H J R U n p := by
  let a := Model.height V K
  have hs := h.system.subset _ h.model.height_mem
  have hi := hd.infinite_slice (trans aleph1In_mem h.model.height_mem)
    (fun x hx ↦ hs x (mem_readPoints.mp hx).1) (hs t ht) hu hh
  let d := hi.natEmbedding _
  choose i hia hie using fun m ↦ (mem_readPoints.mp (d m).property.1).2
  have he (m : ℕ) : ∃ p ∈ g, Chosen P H J R U p (i m) := by
    refine h.choose_row hg (hia m) hu ?_ ?_
    · rw [hie]
      exact (mem_readPoints.mp (d m).property.1).1
    · rw [hie]
      exact (d m).property.2
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hf := Set.finite_lt_nat n
  obtain ⟨p, hp⟩ := h.exists_trace hg
  obtain ⟨q, hq, _, hchosen⟩ := hg.finite hf hp
    (A := fun m q ↦ Chosen P H J R U q (i m)) (fun _ _ _ _ hl h ↦ h.mono hl) fun m _ ↦ he m
  obtain ⟨r, hr, hrq, hsep⟩ := hg.finite (hf.prod hf) hq
    (A := fun ml r ↦ ml.2 ≠ ml.1 → Apart P R r (i ml.1) (i ml.2))
    (fun _ _ _ _ hl h he ↦ (h he).mono hl) fun ml _ ↦ by
      by_cases hne : ml.2 = ml.1
      · exact ⟨q, hq, fun h ↦ (h hne).elim⟩
      obtain ⟨s, hs, ha⟩ := h.trace_apart hg (hia ml.1) (hia ml.2) (by
        rw [hie, hie]
        exact fun he ↦ hne (d.injective (Subtype.ext he.symm)))
      exact ⟨s, hs, fun _ ↦ ha⟩
  exact ⟨r, hr, large_of_list n (fun m ↦ (ZFSet.mem_inter.mp (hia m)).2)
    (fun m hm ↦ (hchosen m hm).mono hrq)
    (fun m hm l hl ↦ hsep (m, l) ⟨hm, hl⟩)⟩

end Frame
end TopologyByExample.Forcing.SplittingLimit
