/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.CutHelpers
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Symmetry
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Interface
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Finite sequences of nodes in `H(θ)`, and conditions with the same compatible conditions

* `fins_mem_space_of_powersets`: `H(θ)` contains the finite sequences of nodes if it contains the
  two power sets of the set of binary sequences.
* `generic_iff_of_compat_iff`: two conditions compatible with the same conditions belong to the
  same generic filters.
* `bridge_fix_record_parts`: a bridge which fixes the record of a poset fixes its parts.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages CaptureCuts TreePoset

variable {M : CTM.{u}}

/-- `nodes V, fins V ∈ HThetaSpace V θ` from the two powersets of `binPairs V`. -/
theorem fins_mem_space_of_powersets {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ : ZFSet.{u}} (hθ : HThetaSize V θ)
    (hPT : powersetIn V (binPairs V) ∈ HThetaSpace V θ)
    (_hPf : powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ HThetaSpace V θ) :
    nodes V ∈ HThetaSpace V θ ∧ fins V ∈ HThetaSpace V θ := by
  have hbpH := hθ.down hPT ((mem_powersetIn binPairs_mem).mpr ⟨binPairs_mem, subset_rfl⟩)
  have hnodesH : nodes V ∈ HThetaSpace V θ :=
    hθ.subset nodes_mem (hθ.prod (hθ.subset trees_mem hPT ZFSet.sep_subset) hbpH) fun _ hz ↦ by
      obtain ⟨T, hT, x, hxT, rfl⟩ := mem_nodes.mp hz
      exact ZFSet.pair_mem_prod.mpr
        ⟨hT, ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp hT).1).2 hxT⟩
  have hfsH := hθ.finSeqs hnodesH
  have hdef_ran : Definable2 V fun f s ↦ s = ran f :=
    ((by zfdef : Definable2 V fun f s ↦ ∀ x ∈ V, x ∈ s ↔ ∃ m ∈ V, ZFSet.pair m x ∈ f)).of_iff
      fun ρ hρ ↦ ⟨fun hiff ↦ ZFSet.ext fun x ↦ by
          rw [mem_ran]
          by_cases hx : x ∈ V
          · exact (hiff x hx).trans
              ⟨fun ⟨m, _, hm⟩ ↦ ⟨m, hm⟩,
               fun ⟨m, hm⟩ ↦ ⟨m, trans (trans (trans (hρ 0) hm)
                 (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hm⟩⟩
          · exact ⟨fun h ↦ (hx (trans (hρ 1) h)).elim, fun ⟨_, hm⟩ ↦
              (hx (trans (trans (trans (hρ 0) hm) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_pair.mpr (.inr rfl)))).elim⟩,
        fun he x _ ↦ by
          rw [he, mem_ran]
          exact ⟨fun ⟨m, hm⟩ ↦ ⟨m, trans (trans (trans (hρ 0) hm)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hm⟩,
            fun ⟨m, _, hm⟩ ↦ ⟨m, hm⟩⟩⟩
  have hex_seq : ∀ s ∈ fins V, ∃ f ∈ finSeqs (nodes V), ran f = s := fun s hs ↦ by
    obtain ⟨hsn, hsf⟩ := mem_fins.mp hs
    classical
    let l := hsf.toFinset.toList
    let f := ZFSet.range fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i]
    have hfV : f ∈ V := by
      have heq : (List.ofFn fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i]).foldr
          insert ∅ = f := ZFSet.ext fun p ↦ by
        rw [mem_list_foldr_insert, List.mem_ofFn, ZFSet.mem_range]
      exact heq ▸ list_foldr_insert_mem _ fun _ hp ↦ by
        obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
        exact pair_mem (trans omega_mem (zfNat_mem_omega i.val))
          (trans nodes_mem (hsn ((Set.Finite.mem_toFinset hsf).mp
            (Finset.mem_toList.mp (List.getElem_mem i.isLt)))))
    refine ⟨f, mem_finSeqs.mpr ⟨zfNat l.length, zfNat_mem_omega l.length,
      ⟨fun _ hp ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hp
        he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt,
          hsn ((Set.Finite.mem_toFinset hsf).mp (Finset.mem_toList.mp (List.getElem_mem i.isLt)))⟩,
       fun _ hm ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l.length) hm)
        have hi : i < l.length := zfNat_mem_iff.mp hm
        exact ⟨l[i], ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, fun _ hy ↦ by
          obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
          have hj_eq : j = ⟨i, hi⟩ := Fin.ext (zfNat_injective h1)
          subst hj_eq; exact h2.symm⟩⟩⟩,
      ZFSet.ext fun x ↦ by
        rw [mem_ran]
        exact ⟨fun ⟨_, hm⟩ ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hm
            (ZFSet.pair_inj.mp he).2 ▸ (Set.Finite.mem_toFinset hsf).mp
              (Finset.mem_toList.mp (List.getElem_mem i.isLt)),
          fun hx ↦ by
            obtain ⟨i, hi, e⟩ := List.mem_iff_getElem.mp
              (Finset.mem_toList.mpr ((Set.Finite.mem_toFinset hsf).mpr hx))
            exact ⟨zfNat i, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, congrArg (ZFSet.pair (zfNat i)) e⟩⟩⟩⟩
  have hsurj : HasSurjectionIn V (finSeqs (nodes V)) (fins V) :=
    ⟨ZFSet.pairSep (fun f s ↦ s = ran f) (finSeqs (nodes V)) (fins V),
     pairSep_mem hdef_ran (finSeqs_mem_of_mem nodes_mem) fins_mem,
     ⟨fun _ hp ↦ let ⟨_, ha, _, hb, he, _⟩ := ZFSet.mem_pairSep.mp hp
        he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
      fun f hf ↦ by
        obtain ⟨n, hn, hfF⟩ := mem_finSeqs.mp hf
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hran : ran f ∈ fins V := mem_fins.mpr
          ⟨fun _ hx ↦ let ⟨_, hm⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfF.1 hm)).2,
           ((Set.finite_univ : (Set.univ : Set (Fin k)).Finite).image
             fun i ↦ apply f (zfNat i.val)).subset fun _ hx ↦ by
               obtain ⟨m, hm⟩ := mem_ran.mp hx
               have hm' := (ZFSet.pair_mem_prod.mp (hfF.1 hm)).1
               obtain ⟨i, rfl⟩ := mem_omega_iff.mp
                 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hm')
               exact ⟨⟨i, zfNat_mem_iff.mp hm'⟩, trivial,
                 apply_eq_of_mem (isFunction_of_isFunc hfF) hm⟩⟩
        exact ⟨ran f, Filling.pair_mem_pairSep.mpr ⟨hf, hran, rfl⟩,
          fun _ hs ↦ (Filling.pair_mem_pairSep.mp hs).2.2⟩⟩,
     fun s hs ↦ let ⟨f, hff, hrf⟩ := hex_seq s hs
       ⟨f, hff, Filling.pair_mem_pairSep.mpr ⟨hff, hs, hrf.symm⟩⟩⟩
  obtain ⟨-, μ, hμθ, hμInj⟩ := (mem_heredCardLtIn hθ.mem hθ.regular.1).mp hfsH
  exact ⟨hnodesH, hθ.of_subset fins_mem
    (fun s hs ↦ hθ.subset (trans fins_mem hs) hnodesH (mem_fins.mp hs).1)
    ⟨μ, hμθ, hasInjectionIn_trans fins_mem (finSeqs_mem_of_mem nodes_mem) (trans hθ.mem hμθ)
      (hasInjectionIn_of_hasSurjectionIn fins_mem (finSeqs_mem_of_mem nodes_mem) hsurj)
      (hasInjectionIn_trans (finSeqs_mem_of_mem nodes_mem)
        (tc_mem (finSeqs_mem_of_mem nodes_mem)) (trans hθ.mem hμθ)
        (hasInjectionIn_of_subset (finSeqs_mem_of_mem nodes_mem) (subset_tc _)) hμInj)⟩⟩

/-- Forcing-equivalent conditions belong to the exact same generic filters. -/
theorem generic_iff_of_compat_iff {V : CTM.{u}} {P : ForcingPoset V.carrier}
    {p q : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P)
    (heq : ∀ r ∈ P.P, P.Compat r p ↔ P.Compat r q) :
    ∀ G, IsGeneric P G → (p ∈ G ↔ q ∈ G) := by
  have hdir {a b : ZFSet.{u}} (hb : b ∈ P.P)
      (h : ∀ r ∈ P.P, P.Compat r a → P.Compat r b) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
      (haG : a ∈ G) : b ∈ G := by
    let : TransitiveModel V.carrier := V.model
    have hD_m : ZFSet.sep (fun u ↦ P.Le u b ∨ ¬ P.Compat u b) P.P ∈ V.carrier := by
      have := P.P_mem; have := P.le_mem; have := trans P.P_mem hb
      unfold ForcingPoset.Compat ForcingPoset.Le; exact sep_mem_of_definable (by zfdef) P.P_mem
    obtain ⟨u, huG, huD⟩ := hG.meets_dense _ hD_m fun v hvP ↦ by
      by_cases hc : P.Compat v b
      · obtain ⟨w, hwP, hwv, hwb⟩ := hc; exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, .inl hwb⟩, hwv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inr hc⟩, P.le_refl v hvP⟩
    exact (ZFSet.mem_sep.mp huD).2.elim (hG.upward huG hb)
      fun hnc ↦ (hnc (h u (hG.subset huG) (hG.compat huG haG))).elim
  intro G hG; exact ⟨hdir hq (fun r hr ↦ (heq r hr).mp) hG, hdir hp (fun r hr ↦ (heq r hr).mpr) hG⟩

/-- A `PaneBridge` fixing `record P ∈ K` puts `P.P, P.le, P.one ∈ K` and fixes all three. -/
theorem bridge_fix_record_parts {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    {P : ForcingPoset V} (b : PaneBridge V V θ K)
    (hK : record P ∈ K) (hm : b.map (record P) = record P) :
    P.P ∈ K ∧ P.le ∈ K ∧ P.one ∈ K ∧
    b.map P.P = P.P ∧ b.map P.le = P.le ∧ b.map P.one = P.one := by
  obtain ⟨hPK, h2K⟩ := b.source.unpair hK
  obtain ⟨hLK, h1K⟩ := b.source.unpair h2K
  rw [record, triple, b.pair hPK h2K, b.pair hLK h1K] at hm
  simp only [ZFSet.pair_inj] at hm
  exact ⟨hPK, hLK, h1K, hm.1, hm.2.1, hm.2.2⟩

end TopologyByExample.Forcing.CaptureFinal
