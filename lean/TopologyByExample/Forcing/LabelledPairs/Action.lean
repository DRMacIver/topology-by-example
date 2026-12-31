/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Schedule
public import TopologyByExample.Forcing.LabelledPairs.Selection
import TopologyByExample.Forcing.LabelledPairs.Poset
import TopologyByExample.Forcing.OCAZFC.Iteration

/-!
# Acting on a guess of a labelled family

The fresh labels chosen at the guessed stage allow an admissible order adding a clique.
The stage order therefore carries a clique map too. Its generic filter supplies the
required uncountable clique in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC MillerReflect

variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier}
  {G K : Set ZFSet.{u}} {α X x e EX : ZFSet.{u}}

private theorem Schedule.cliqueMap (S : Schedule B T) (hT : HasCCC M.carrier T)
    {hα : α ∈ aleph2In M.carrier} (hK : IsGeneric (B.poset (B.index_lt hα)) K)
    (hb : CountablyBounded M.carrier α) (he : e ∈ M.carrier)
    (hef : ZFSet.IsFunc (aleph1In M.carrier) α e)
    (hes : ∀ β ∈ α, ∃ i ∈ aleph1In M.carrier, apply e i = β)
    (hx : x ∈ (M.extend _ hK).carrier)
    (hxf : ZFSet.IsFunc (aleph1In (M.extend _ hK).carrier) (omegaFunsIn (M.extend _ hK).carrier) x)
    (hf : Fresh hK (ran x))
    (hEX : EX ⊆ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
    (hxE : ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply x a)
    (hans : IsAnswerFor admissible (ZFSet.pair T.P T.le) (M.extend _ hK).carrier
      (aleph1In M.carrier) EX (basis true) (B.rel hα K)) :
    ∃ m ∈ (M.extend _ hK).carrier, IsCliqueMap (aleph1In (M.extend _ hK).carrier)
      (colouredPairs (M.extend _ hK).carrier (aleph1In (M.extend _ hK).carrier) EX (basis true))
      (B.rel hα K) m := by
  have hcc := fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hcc hK
  have ht := lift_hasCCC_of_prod hcc (S.prod hT (B.index_lt hα)) hK
  rw [← h1] at hef hes hEX hxE hans
  have hxs := ran_subset_of_isFunc hxf
  obtain ⟨y, hy, hs, hyi, hd, ⟨st⟩⟩ := hf.exists_stages (hα := hα) hb he hef hes
    (ran_mem hx) hxs T
  have hY := ran_mem hy
  obtain ⟨i, hi, hii, hc⟩ := exists_section_codes hY hs hEX (basis_subset true) hx hxf hxE
  have hYs := hs.trans hxs
  have hfn := fun z hz ↦ (mem_omegaFunsIn.mp (hYs (x := z) hz)).2
  obtain ⟨R, hR, hRs, hRb, hRt, hm⟩ := st.exists_cliqueMap ht hY hYs hy hyi hi hii
    fun a ha b hb hne h ↦ hc a ha b hb hne
      ((edge_iff_openPair (hfn a ha) (hfn b hb)).mp ⟨hd a ha b hb hne, h⟩)
  exact hans.exists_cliqueMap ⟨R, hR, admissible_of_productThin hRs hRb hRt, hm⟩

/-- A guess with fresh labels supplies a clique in the last model. -/
theorem Schedule.hasClique (S : Schedule B T) (hT : HasCCC M.carrier T)
    (hG : IsGeneric (B.poset B.index_top) G) {hα : α ∈ aleph2In M.carrier}
    (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α))
    (hb : CountablyBounded M.carrier α) (he : e ∈ M.carrier)
    (hef : ZFSet.IsFunc (aleph1In M.carrier) α e)
    (hes : ∀ β ∈ α, ∃ i ∈ aleph1In M.carrier, apply e i = β)
    (hx : x ∈ (M.extend _ hK).carrier)
    (hxf : ZFSet.IsFunc (aleph1In (M.extend _ hK).carrier) (omegaFunsIn (M.extend _ hK).carrier) x)
    (hf : Fresh hK (ran x)) (hs : ran x ⊆ X)
    (hEX : EX ⊆ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
    (hxE : ∀ a ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
      ZFSet.pair a (ZFSet.pair n m) ∈ EX ↔ ZFSet.pair n m ∈ apply x a)
    (hans : IsAnswerFor admissible (ZFSet.pair T.P T.le) (M.extend _ hK).carrier
      (aleph1In M.carrier) EX (basis true) (B.rel hα (B.res G α))) :
    HasClique (M.extend _ hG).carrier X := by
  have hcc := fsIter_hasCCC M B.mem B.func
  have hKG := earlier_sub hG hα
  have h1 := ccc_aleph1In_eq M _ (hcc _ (B.index_lt hα)) hK
  have h1' : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := h1
  have h1G : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (hcc _ B.index_top) hG
  obtain ⟨m, hm, hmap⟩ := S.cliqueMap hT hK hb he hef hes hx hxf hf hEX hxE hans
  obtain ⟨H, hH, hHs, -, -, hHd, hHm⟩ := fsIter_stage_generic_filter M B.mem B.func hα
    (S.good _ hα) hG
  obtain ⟨J, hJ, hJs, hJu, hJA⟩ := hmap.exists_clique hKG (h1G.trans h1.symm) hm hH
    (h1.symm ▸ hHs) hHd (by rwa [h1'])
  rw [← h1'] at hEX hxE
  rw [h1G, ← h1'] at hJs
  obtain ⟨A, hA, hAs, hAu, hAe⟩ := exists_homogeneous (hKG hx) hxf hJ hJs hJu
    (B := basis true) fun i hi j hj hne ↦
      (sectionPair_iff (fun y hy ↦ (mem_omegaFunsIn.mp hy).2) hEX (basis_subset true) hxf
        hxE (hJs hi) (hJs hj)).mp (mem_colouredPairs.mp (hJA i hi j hj hne)).2.2
  have has := hAs.trans (ran_subset_of_isFunc hxf)
  refine ⟨A, hA, hAs.trans hs, hAu, fun a ha b hb hne ↦ ?_⟩
  exact (edge_iff_openPair (mem_omegaFunsIn.mp (has ha)).2 (mem_omegaFunsIn.mp (has hb)).2).mpr
    (hAe a ha b hb hne)

end TopologyByExample.Forcing.LabelledPairs
