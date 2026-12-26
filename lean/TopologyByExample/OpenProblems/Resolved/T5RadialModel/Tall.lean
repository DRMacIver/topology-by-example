/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Columns
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Schedule

/-!
# Reflection of tallness to the stage before an ideal forcing

An unbounded set at the reflection point can be new there. To find an
infinite orthogonal subset, reflect the existential test on a bounded
initial segment of the unbounded set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection ProperIteration

variable {M : CTM.{u}} {S I X : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  {T δ L : ZFSet.{u}} {hG : FinalGeneric S G}

private theorem tall_at (hp : AllPicOn S L)
    (hs : Reflects hG δ (StageReflection.Supplies hG (Test (aleph1In M.carrier) T)))
    (hδ : aleph1In M.carrier ∈ δ)
    (ht : Tall (M.extend _ hG).carrier (aleph1In M.carrier) T) :
    Tall (stage hG hs.index).carrier (aleph1In M.carrier) T := by
  let W := (M.extend _ hG).carrier
  let V := (stage hG hs.index).carrier
  have hMV : M.carrier ⊆ V := ground_subset hG hs.index
  have hVW : V ⊆ W := upTo_subset hG hs.index
  have hMW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have he : aleph1In W = aleph1In M.carrier := iter_aleph1 hp.proper _ hG
  intro B hB hb
  obtain ⟨C, hC, hc, hcc, hi, hav⟩ := ht B (hVW hB) hb
  have hc1 : C ⊆ aleph1In W := he.symm ▸ (show C ⊆ aleph1In M.carrier from
    fun _ h ↦ hb.1 (hc h))
  obtain ⟨γ, hg, hcg⟩ := exists_bound_of_isCountableIn_aleph1 (M := W) hC hc1 hcc
  rw [he] at hg
  have hγ := trans h1 hg
  have hD : B ∩ γ ∈ V := inter_mem hB (hMV hγ)
  have hDc : IsCountableIn V (B ∩ γ) := by
    obtain ⟨f, hf, hin⟩ := isCountableIn_of_mem_aleph1In hg
    exact isCountableIn_of_subset hD (hMV hγ) (fun _ hj ↦ (ZFSet.mem_inter.mp hj).2)
      ⟨f, hMV hf, hin⟩
  have hsub : C ⊆ B ∩ γ := fun j hj ↦ ZFSet.mem_inter.mpr ⟨hc hj, hcg j hj⟩
  obtain ⟨b, hb'⟩ := hi.nonempty
  obtain ⟨x, hx, hl⟩ := lists_of_countable hD hDc (hsub hb')
  obtain ⟨y, hy, hl'⟩ := lists_of_countable (V := W) hC hcc (b := b) hb'
  have hx' : AtStage hG δ x :=
    ⟨hs.index, hx, widen hl.1 (fun _ hj ↦ hs.high.1.1.isTransitive _ hδ
      (hb.1 (ZFSet.mem_inter.mp hj).1))⟩
  have hy' : y ∈ sequences hG := (mem_funsIn omega_mem (hMW aleph2In_mem)).mpr
    ⟨hy, widen hl'.1 (fun _ hj ↦ isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (hb.1 (hc hj)))⟩
  have htest : Test (aleph1In M.carrier) T x y := by
    unfold Test
    rw [hl.range_eq, hl'.range_eq]
    exact ⟨hsub, hi, hav, hl, hl'⟩
  obtain ⟨z, ⟨hz, hm, hf⟩, hzx, hi', hav', _⟩ :=
    hs.witness hp.proper hx' ⟨y, hy', htest⟩
  rw [hl.range_eq] at hzx
  exact ⟨_, ran_mem hm, fun _ hj ↦ (ZFSet.mem_inter.mp (hzx hj)).1,
    hasInjectionIn_ran_of_func omega_mem hm hf, hi', hav'⟩

/-- A final table and the assertion that every unbounded set contains an infinite
orthogonal set hold together at a high limit before the end of the iteration. -/
theorem reflect_tall (hG : FinalGeneric S G) (hch : CHIn M.carrier) (hp : AllPicOn S L)
    (hT : T ∈ (M.extend _ hG).carrier)
    (hsub : T ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (ht : Tall (M.extend _ hG).carrier (aleph1In M.carrier) T) :
    ∃ δ, ∃ hd : δ ∈ aleph2In M.carrier, aleph1In M.carrier ∈ δ ∧
      HighLimit (M.extend _ hG).carrier δ ∧
      (∃ α ∈ δ, ∃ ha : α ∈ aleph2In M.carrier, T ∈ (stage hG ha).carrier) ∧
      T ∈ (stage hG hd).carrier ∧
        Tall (stage hG hd).carrier (aleph1In M.carrier) T := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨α, ha, hu⟩ := exists_stage_of_subset (hp.aleph2CC hch) hG (prod_mem h1 h1)
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In) hT hsub
  have hb : ∃ b ∈ aleph2In M.carrier, α ⊆ b ∧ aleph1In M.carrier ⊆ b := by
    rcases
        (isOrdinal_aleph2In.mem ha).subset_total (isOrdinal_aleph1In (M := M.carrier)) with h | h
    · exact ⟨_, aleph1In_mem_aleph2In, h, fun _ hx ↦ hx⟩
    exact ⟨_, ha, fun _ hx ↦ hx, h⟩
  obtain ⟨b, hb', ha', h1'⟩ := hb
  obtain ⟨δ, hd, hs⟩ := (supplies hG hch hp (definable_test (hm h1) hT)).reflect hch hp hb'
  have hδ : aleph1In M.carrier ∈ δ := by
    rcases isOrdinal_aleph1In.subset_iff_eq_or_mem (isOrdinal_aleph2In.mem hb') |>.mp h1' with h | h
    · exact h.symm ▸ hd
    exact hs.high.1.1.isTransitive _ hd h
  exact ⟨_, hs.index, hδ, hs.high, ⟨b, hd, hb', hu _ hb' ha'⟩, hu δ hs.index
    (fun _ h ↦ hs.high.1.1.isTransitive _ hd (ha' h)), tall_at hp hs hδ ht⟩

end TopologyByExample.Forcing.Columns
