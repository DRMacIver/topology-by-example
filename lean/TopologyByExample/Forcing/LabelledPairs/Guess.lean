/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Schedule
public import TopologyByExample.Forcing.LabelledPairs.Basis
public import TopologyByExample.Forcing.LabelledPairs.Early
import TopologyByExample.Forcing.OCAZFC.Iteration
import TopologyByExample.Forcing.Square.Density

/-!
# A correct guess for a sequence of labelled pairs

Code the sequence by the membership relation on its sections. We ask for a guess at
a stage closed both under a prescribed ground function and under the supports of
the names for these sections. Thus the guessed relation in the earlier model codes
exactly the desired initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC MillerReflect PartitionForcing

variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {b τ τB Y : ZFSet.{u}}

private theorem Schedule.closed_guess (S : Schedule B T) (hCH : CHIn M.carrier)
    (hb : b ∈ M.carrier) (hbf : ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) b)
    (hτ : τ ∈ ocaNamesSeq M.carrier) (hB : τB ∈ ocaNamesB M.carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧
      (∀ ρ ∈ α, ∃ γ ∈ α, ρ ∈ γ ∧ apply b γ ∈ α) ∧
      ∃ e ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) α e ∧
        (∀ i ∈ α, ∃ ξ ∈ aleph1In M.carrier, apply e ξ = i) ∧
        ∃ τX ∈ ocaNamesX M.carrier,
          AnswersFor admissible (ZFSet.pair T.P T.le) B hα τX τB ∧
          (∀ ξ ∈ aleph1In M.carrier, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
            apply τX (ZFSet.pair ξ k) = apply τ (ZFSet.pair (apply e ξ) k)) ∧
          (∀ k ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
            ∀ t ∈ apply τX k, t ∈ fsDomain M.carrier α) ∧
          ∀ k ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}),
            ∀ t ∈ apply τB k, t ∈ fsDomain M.carrier α := by
  have h2 := aleph2In_mem (M := M.carrier)
  have hκo := isOrdinal_aleph2In (M := M.carrier)
  have h1 := aleph1In_mem (M := M.carrier)
  have hτM := ((mem_ocaNames (prod_mem h2 (prod_mem omega_mem omega_mem))).mp hτ).1
  have hp := empty_mem_fsDomain h2
  obtain ⟨d, hd, hdf, -⟩ := exists_selector_of_definable ocaNamesT_mem h2
    (P := fun _ y ↦ y = aleph1In M.carrier) (by zfdef) fun _ _ ↦
      ⟨_, aleph1In_mem_aleph2In, rfl⟩
  let R := OCAClosed M.carrier d τ ∅ τB
  have hR : Definable2 M.carrier R := definable2_ocaClosed hd hτM (empty_mem _)
    (trans ocaNamesB_mem hB)
  have hcof (x) (hx : x ∈ aleph2In M.carrier) :
      ∃ y ∈ aleph2In M.carrier, x ∈ y ∧ R x y ∧ apply b x ∈ y := by
    obtain ⟨z, hz, hxz, hr⟩ := closed_cofinal hCH hd hdf hτ hp hB x hx
    have ha := apply_mem_codomain hbf hx
    have hu := union_mem_of_isOrdinal hκo hz ha
    have hy := isLimitOrdinal_aleph2In.2.2 _ hu
    have hzy := ord_mem_zfSucc_of_subset (hκo.mem hz) (hκo.mem hu)
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
    exact ⟨_, hy, (hκo.mem hy).isTransitive _ hzy hxz, closed_mono hy hzy hr,
      ord_mem_zfSucc_of_subset (hκo.mem ha) (hκo.mem hu) fun _ h ↦
        ZFSet.mem_union.mpr (.inr h)⟩
  obtain ⟨α, hα, hc, hcl, e, he, hef, hes, τX, hX, ha, hxs⟩ :=
    S.guess _ hp τ hτ τB hB (fun x y ↦ R x y ∧ apply b x ∈ y) (by zfdef [hR]) hcof
      fun _ _ _ _ _ hz hyz h ↦ ⟨closed_mono hz hyz h.1, (hκo.mem hz).isTransitive _ hyz h.2⟩
  have hc' : ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ R γ α := by
    intro β hβ
    obtain ⟨γ, hγ, hβγ, hr, -⟩ := hcl β hβ
    exact ⟨γ, hγ, hβγ, hr⟩
  refine ⟨α, hα, hc, ?_, e, he, hef, hes, τX, hX, ha, hxs,
    (stage_supports hα hc hc' hτ hB hp hef hxs).2⟩
  intro β hβ
  obtain ⟨γ, hγ, hβγ, -, hr⟩ := hcl β hβ
  exact ⟨γ, hγ, hβγ, hr⟩

/-- Correctly guess an initial segment of a sequence in the final model, with closure
under the specified bound. -/
theorem Schedule.guess_sections (S : Schedule B T) (hCH : CHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G)
    (hb : b ∈ M.carrier) (hbf : ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) b)
    (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧
      (∀ ρ ∈ α, ∃ γ ∈ α, ρ ∈ γ ∧ apply b γ ∈ α) ∧
      ∃ e ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) α e ∧
        (∀ i ∈ α, ∃ ξ ∈ aleph1In M.carrier, apply e ξ = i) ∧
        ∃ EX ∈ (earlier hG hα).carrier,
          EX ⊆ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega) ∧
          (∀ ξ ∈ aleph1In M.carrier, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
            ZFSet.pair ξ k ∈ EX ↔ k ∈ apply Y (apply e ξ)) ∧
          IsAnswerFor admissible (ZFSet.pair T.P T.le) (earlier hG hα).carrier
            (aleph1In M.carrier) EX (basis true) (B.rel hα (B.res G α)) := by
  let N := (M.extend _ hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h2 := aleph2In_mem (M := M.carrier)
  have hw := omega_mem (M := M.carrier)
  have hw2 := prod_mem hw hw
  have hF := finSeqs_mem_of_mem hw
  let Z := ZFSet.pairSep (fun i k ↦ k ∈ apply Y i) (aleph2In M.carrier)
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hZ : Z ∈ N := pairSep_mem (by zfdef) (hs h2) (hs hw2)
  have hZs : Z ⊆ ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    intro p hp
    obtain ⟨i, hi, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩
  obtain ⟨τ, hτ, hτv⟩ := exists_ocaNames (M := M) (hBookM := B.mem) (hBookFunc := B.func)
    hG (prod_mem h2 hw2) hZ hZs
  obtain ⟨τB, hB, hBv⟩ := exists_ocaNames (M := M) (hBookM := B.mem) (hBookFunc := B.func)
    hG (prod_mem hF hF) (basis_mem true) (basis_subset true)
  obtain ⟨α, hα, hc, hcl, e, he, hef, hes, τX, hX, hans, hseq, hXs, hBs⟩ :=
    S.closed_guess hCH hb hbf hτ hB
  have hK := Book.res_generic B.index_top (B.index_lt hα)
    (B.subset_of_mem B.index_top hα) hG
  have hD := prod_mem (aleph1In_mem (M := M.carrier)) hw2
  have hEX := ocaVal_mem_extend hK hD ((mem_ocaNames hD).mp hX).1
  refine ⟨α, hα, hc, hcl, e, he, hef, hes, _, hEX, ZFSet.sep_subset, ?_, ?_⟩
  · intro ξ hξ k hk
    have hi := isOrdinal_aleph2In.isTransitive _ hα (apply_mem_codomain hef hξ)
    have h := nameValue_res hG hα hXs
    rw [h, mem_ocaVal, hseq ξ hξ k hk, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hξ, hk⟩)]
    have hz : ZFSet.pair (apply e ξ) k ∈ Z ↔ k ∈ apply Y (apply e ξ) :=
      pair_mem_pairSep.trans (and_iff_right hi |>.trans (and_iff_right hk))
    rw [← hz, ← hτv, mem_ocaVal, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩)]
    rfl
  · have ha := hans _ hK
    rw [(nameValue_res hG hα hBs).trans hBv] at ha
    exact ha

end TopologyByExample.Forcing.LabelledPairs
