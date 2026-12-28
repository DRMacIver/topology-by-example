/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.ClosedPartition.Family
public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing

/-!
# A partition of the Cantor set into `ℵ₁` closed sets without the continuum hypothesis

Start with a model of the continuum hypothesis. Add a generic family of disjoint trees with
countable conditions, and then `ℵ₂` random reals. The first forcing adds no countable subsets of
the ground model, so both models have the same random forcing. A name for a real in the random
extension is a countable set of the ground model. By genericity the family contains a tree in which
the name lies below a dense set of conditions. So the bodies of the trees, of which there are
`ℵ₁`, form a partition of the Cantor set of the final model, and `𝔠 = ℵ₂` there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ClosedPartition

open TransitiveModel

/-- In `M` there are at most `ℵ₁` binary trees, pairwise apart, whose bodies cover the Cantor set,
and the tree of every eventually constant sequence is one of them. -/
def PartitionIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ F ∈ M, HasInjectionIn M F (aleph1In M) ∧ (∀ T ∈ F, IsTree T) ∧
    (∀ S ∈ F, ∀ T ∈ F, S ≠ T → Apart S T) ∧
    (∀ s ∈ rndBinSeqs.{u}, ∀ b ∈ zfNat.{u} 2, ∃ T ∈ F, ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ Near t s b) ∧
    ∀ x ∈ cantorRealsIn M, ∃ T ∈ F, InTreeBody x T

/-- Countably closed forcing adds no countable subsets of ground model sets. -/
theorem mem_of_countable (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hc : IsCountablyClosedIn M.carrier poset) {H : Set ZFSet.{u}} (hH : IsGeneric poset H)
    {a A : ZFSet.{u}} (ha : a ∈ M.carrier) (hA : A ∈ (M.extend poset hH).carrier) (hAa : A ⊆ a)
    (hAc : IsCountableIn (M.extend poset hH).carrier A) : A ∈ M.carrier := by
  have haN : a ∈ (M.extend poset hH).carrier := subset_genericExtension poset hH.one_mem ha
  rcases (isCountableIn_iff_empty_or_surj hA).mp hAc with rfl | ⟨f, hf, hff, hfs⟩
  · exact empty_mem _
  have hfa : ZFSet.IsFunc ZFSet.omega a f := by
    refine ⟨fun p hp ↦ ?_, hff.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hAa hy⟩
  have hfM := countablyClosed_no_new_funs_omega M poset hc hH ha f
    ((mem_funsIn omega_mem haN).mpr ⟨hf, hfa⟩)
  have hr : ran f = A := by
    ext y
    rw [mem_ran]
    constructor
    · rintro ⟨x, hx⟩
      exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
    · intro hy
      obtain ⟨x, _, hx⟩ := hfs y hy
      exact ⟨x, hx⟩
  exact hr ▸ ran_mem hfM

section Random

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {κ : ZFSet.{u}}

theorem randomP_eq (hM : κ ∈ M) (hN : κ ∈ N)
    (hf : funsIn N ZFSet.omega κ = funsIn M ZFSet.omega κ)
    (hp : powersetIn N rndBinSeqs = powersetIn M rndBinSeqs) :
    rndPosetP N κ = rndPosetP M κ := by
  ext p
  rw [mem_rndPosetP hN, mem_rndPosetP hM, hf, hp]

theorem randomLe_subset (hM : κ ∈ M) (hN : κ ∈ N) (h : rndPosetP N κ = rndPosetP M κ) :
    rndPosetLe N κ ⊆ rndPosetLe M κ := by
  intro p hp
  have hs : rndPosetLe N κ ⊆ ZFSet.prod (rndPosetP N κ) (rndPosetP N κ) := by
    unfold rndPosetLe
    exact ZFSet.sep_subset
  obtain ⟨p₂, h₂, p₁, h₁, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
  obtain ⟨e₂, _, T₂, _, rfl, _⟩ := (mem_rndPosetP hN).mp h₂
  obtain ⟨e₁, _, T₁, _, rfl, _⟩ := (mem_rndPosetP hN).mp h₁
  obtain ⟨_, _, h'⟩ := (mem_rndPosetLe hN).mp hp
  exact (mem_rndPosetLe hM).mpr ⟨h ▸ h₂, h ▸ h₁, h'⟩

theorem randomLe_eq (hM : κ ∈ M) (hN : κ ∈ N) (h : rndPosetP N κ = rndPosetP M κ) :
    rndPosetLe N κ = rndPosetLe M κ :=
  ZFSet.ext fun _ ↦ ⟨fun hx ↦ randomLe_subset hM hN h hx,
    fun hx ↦ randomLe_subset hN hM h.symm hx⟩

end Random

/-- The bounded formula for a clash. -/
theorem clash_def (P le R q B : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ s ∈ ρ B, ∃ s' ∈ ρ B, (∀ i ∈ dom s, i ∈ dom s') ∧ ¬ s ⊆ s' ∧
      (∃ t ∈ ρ P, ZFSet.pair s t ∈ ρ R ∧ ZFSet.pair (ρ q) t ∈ ρ le) ∧
        ∃ t ∈ ρ P, ZFSet.pair s' t ∈ ρ R ∧ ZFSet.pair (ρ q) t ∈ ρ le) :=
  PureDelta0.bex B (PureDelta0.bex (B + 1)
    ((PureDelta0.ball_dom 1 (PureDelta0.mem_dom 0 1)).and ((PureDelta0.subset 1 0).not.and
      ((PureDelta0.bex (P + 2) ((PureDelta0.pair_mem 2 0 (R + 3)).and
        (PureDelta0.pair_mem (q + 3) 0 (le + 3)))).and
      (PureDelta0.bex (P + 2) ((PureDelta0.pair_mem 1 0 (R + 3)).and
        (PureDelta0.pair_mem (q + 3) 0 (le + 3))))))))

/-- The families that decide a given relation below a given condition are dense. -/
theorem exists_family (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hbound : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      ∀ g ∈ omegaFunsIn (M.extend poset hG).carrier, ∃ f ∈ omegaFunsIn M.carrier,
        EventuallyLe g f)
    {H : Set ZFSet.{u}} (hH : IsGeneric (familyPoset M.carrier) H) {R p : ZFSet.{u}}
    (hR : R ∈ M.carrier) (hp : p ∈ poset.P) :
    ∃ c ∈ H, ∃ q ∈ poset.P, ZFSet.pair q p ∈ poset.le ∧ (Clash poset.P poset.le R q ∨
      ∃ K ∈ c, Block poset.P poset.le R q K) := by
  let E := ZFSet.sep (fun c ↦ ∃ q ∈ poset.P, ZFSet.pair q p ∈ poset.le ∧
    (Clash poset.P poset.le R q ∨ ∃ K ∈ c, Block poset.P poset.le R q K)) (familiesIn M.carrier)
  have hpM : p ∈ M.carrier := TransitiveModel.trans poset.P_mem hp
  have hE : E ∈ M.carrier := sep_mem (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 5 3).and
      ((clash_def 2 3 4 0 6).or (PureDelta0.bex 1 (block_def 3 1 0 7)))))
    [poset.P, poset.le, R, p, rndBinSeqs]
    (by simp [poset.P_mem, poset.le_mem, hR, hpM, rndBinSeqs_mem]) familiesIn_mem
  have hd : (familyPoset M.carrier).IsDense E := by
    intro c hc
    have hc' : c ∈ familiesIn M.carrier := hc
    obtain ⟨⟨hcM, hcT, hcc⟩, hC, hap⟩ := mem_familiesIn.mp hc'
    obtain ⟨S₀, hS₀⟩ := constTreesIn_nonempty (M := M.carrier)
    obtain ⟨q, hq, hqp, h⟩ := exists_extension M poset hbound hcM hcc ⟨S₀, hC hS₀⟩
      (fun S hS ↦ (mem_treesIn.mp (hcT hS)).2) hR hp
    rcases h with h | ⟨K, hK, hKt, hb, hKc | hKa⟩
    · exact ⟨c, ZFSet.mem_sep.mpr ⟨hc', q, hq, hqp, Or.inl h⟩,
        familyPoset_le.mpr ⟨hc', hc', fun _ h ↦ h⟩⟩
    · exact ⟨c, ZFSet.mem_sep.mpr ⟨hc', q, hq, hqp, Or.inr ⟨K, hKc, hb⟩⟩,
        familyPoset_le.mpr ⟨hc', hc', fun _ h ↦ h⟩⟩
    · have hi : insert K c ∈ familiesIn M.carrier := by
        refine mem_familiesIn.mpr ⟨⟨insert_mem hK hcM, fun S hS ↦ ?_,
          isCountableIn_insert hK hcM hcc⟩, fun S hS ↦ ZFSet.mem_insert_of_mem _ (hC hS),
          fun S hS T hT hne ↦ ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hS with rfl | hS
          · exact mem_treesIn.mpr ⟨hK, hKt⟩
          · exact hcT hS
        · rcases ZFSet.mem_insert_iff.mp hS with hSK | hS' <;>
            rcases ZFSet.mem_insert_iff.mp hT with hTK | hT'
          · exact (hne (hSK.trans hTK.symm)).elim
          · exact hSK ▸ hKa T hT'
          · exact hTK ▸ (hKa S hS').symm
          · exact hap S hS' T hT' hne
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hi, q, hq, hqp, Or.inr ⟨K, ZFSet.mem_insert _ _, hb⟩⟩,
        familyPoset_le.mpr ⟨hi, hc', fun S hS ↦ ZFSet.mem_insert_of_mem _ hS⟩⟩
  obtain ⟨c, hc, hcE⟩ := hH.meets_dense E hE hd
  exact ⟨c, hc, (ZFSet.mem_sep.mp hcE).2⟩

/-- A real of a ccc extension is described by a countable relation between finite sequences and
conditions. -/
theorem exists_relation (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {x : ZFSet.{u}}
    (hx : x ∈ (M.extend poset hG).carrier) :
    ∃ R ∈ M.carrier, R ⊆ ZFSet.prod rndBinSeqs poset.P ∧ IsCountableIn M.carrier R ∧
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ x ↔ ∃ t ∈ G, ZFSet.pair s t ∈ R := by
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  let X := ZFSet.sep (fun s ↦ s ⊆ x) rndBinSeqs
  have hX : X ∈ (M.extend poset hG).carrier :=
    sep_mem (PureDelta0.subset 0 1) [x] (by simp [hx]) rndBinSeqs_mem
  obtain ⟨τ, hτ, hτn, hτv⟩ := hX
  obtain ⟨F, hF, _, hFi⟩ := ccc_nice_antichain_map M poset hB hτ hτn
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hB (antichainsIn_mem poset)).mp hF
  have hFF := isFunction_of_isFunc hFf
  have hFa {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs) := (mem_antichainsIn poset).mp
    (apply_mem_codomain hFf hs)
  let U := ZFSet.sUnion (ran F)
  have hrF := ran_mem hFM
  have hU : U ∈ M.carrier := sUnion_mem hrF
  have hrr {A : ZFSet.{u}} (hA : A ∈ ran F) : A ∈ M.carrier ∧ poset.IsAntichain A := by
    obtain ⟨s, hs⟩ := mem_ran.mp hA
    exact (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFf.1 hs)).2
  have hUc : IsCountableIn M.carrier U := isCountableIn_sUnion_of_isCountableIn hrF
    (isCountableIn_of_hasInjectionIn hrF hB (hasInjectionIn_ran_of_func hB hFM hFf)
      isCountableIn_rndBinSeqs) fun A hA ↦ hccc A (hrr hA).1 (hrr hA).2
  let R := ZFSet.sep (fun p ↦ ∃ A ∈ ran F, ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair s A ∈ F ∧ ∃ t ∈ A,
    p = ZFSet.pair s t) (ZFSet.prod rndBinSeqs U)
  have hBU := prod_mem hB hU
  have hR : R ∈ M.carrier := sep_mem (PureDelta0.bex 1 (PureDelta0.bex 3
      ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.bex 1 (PureDelta0.isPair 1 0 3)))))
    [ran F, rndBinSeqs, F] (by simp [hrF, hB, hFM]) hBU
  have hUP : U ⊆ poset.P := fun t ht ↦ by
    obtain ⟨A, hA, ht⟩ := ZFSet.mem_sUnion.mp ht
    exact (hrr hA).2.1 ht
  have hRm {s t : ZFSet.{u}} (hs : s ∈ rndBinSeqs) : ZFSet.pair s t ∈ R ↔ t ∈ apply F s := by
    have hp := pair_apply_mem hFF ((dom_eq_of_isFunc hFf).symm ▸ hs)
    constructor
    · intro h
      obtain ⟨_, A, _, s', _, hA, t', ht, he⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (apply_eq_of_mem hFF hA).symm ▸ ht
    · intro ht
      have hA : apply F s ∈ ran F := mem_ran.mpr ⟨s, hp⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_sUnion.mpr ⟨_, hA, ht⟩⟩,
        _, hA, s, hs, hp, t, ht, rfl⟩
  refine ⟨R, hR, fun p hp ↦ ?_, isCountableIn_of_subset hR hBU ZFSet.sep_subset
    (isCountableIn_prod hB hU isCountableIn_rndBinSeqs hUc), fun s hs ↦ ?_⟩
  · obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
    exact ZFSet.pair_mem_prod.mpr ⟨hs, hUP ht⟩
  · have h := hFi s hs G hG
    rw [hτv, ZFSet.mem_sep, and_iff_right hs] at h
    rw [h]
    exact exists_congr fun t ↦ by rw [hRm hs, and_comm]

/-- There is a model with a partition of the Cantor set into at most `ℵ₁` closed sets in which the
continuum hypothesis fails. -/
theorem exists_model : ∃ N : CTM.{u}, ¬ CHIn N.carrier ∧ PartitionIn N.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  let Q := familyPoset M₀.carrier
  have hQ : IsCountablyClosedIn M₀.carrier Q := familyPoset_countablyClosed
  obtain ⟨H, hH, _⟩ := exists_generic M₀ Q Q.one_mem_P
  let M₁ := M₀.extend Q hH
  have h01 : M₀.carrier ⊆ M₁.carrier := fun _ hx ↦ subset_genericExtension Q hH.one_mem hx
  have hCH : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ Q hQ hH (gchIn_implies_chIn hGCH)
  let κ := aleph2In M₁.carrier
  have hκ₁ : κ ∈ M₁.carrier := aleph2In_mem
  have hκ₀ : κ ∈ M₀.carrier :=
    (isOrdinal_mem_genericExtension_iff hH isOrdinal_aleph2In).mp hκ₁
  have hωκ : ZFSet.omega.{u} ⊆ κ := omega_subset_alephNatIn 2
  have hB {M : CTM.{u}} : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hP : rndPosetP M₁.carrier κ = rndPosetP M₀.carrier κ := by
    refine randomP_eq hκ₀ hκ₁ (ZFSet.ext fun f ↦ ?_) (ZFSet.ext fun T ↦ ?_)
    · refine ⟨fun hf ↦ (mem_funsIn omega_mem hκ₀).mpr
        ⟨countablyClosed_no_new_funs_omega M₀ Q hQ hH hκ₀ f hf,
          ((mem_funsIn omega_mem hκ₁).mp hf).2⟩, fun hf ↦ ?_⟩
      obtain ⟨h, h'⟩ := (mem_funsIn omega_mem hκ₀).mp hf
      exact (mem_funsIn omega_mem hκ₁).mpr ⟨h01 h, h'⟩
    · rw [mem_powersetIn hB, mem_powersetIn hB]
      exact and_congr_left fun hT ↦ ⟨fun h ↦ mem_of_countable M₀ Q hQ hH hB h hT
        (isCountableIn_of_subset h hB hT isCountableIn_rndBinSeqs), fun h ↦ h01 h⟩
  have hle := randomLe_eq hκ₀ hκ₁ hP
  let P₀ := randomPoset M₀.carrier κ hκ₀ hωκ
  let P₁ := randomPoset M₁.carrier κ hκ₁ hωκ
  have hP' : P₁.P = P₀.P := hP
  have hle' : P₁.le = P₀.le := hle
  have hccc : HasCCC M₁.carrier P₁ := randomPoset_hasCCC hκ₁ hωκ
  obtain ⟨G, hG, _⟩ := exists_generic M₁ P₁ P₁.one_mem_P
  let N := M₁.extend P₁ hG
  have h1N : M₁.carrier ⊆ N.carrier := fun _ hx ↦ subset_genericExtension P₁ hG.one_mem hx
  have h1 : aleph1In N.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ P₁ hccc hG
  have h2 : aleph2In N.carrier = κ := ccc_aleph2In_eq M₁ P₁ hccc hG
  refine ⟨N, fun hc ↦ ?_, ?_⟩
  · have hr : HasInjectionIn N.carrier κ (powersetIn N.carrier ZFSet.omega) :=
      randomPoset_adds_kappa_reals M₁ hκ₁ hωκ
        (hasInjectionIn_infinite_ord_prod_omega hκ₁ isOrdinal_aleph2In hωκ) hG
    refine not_hasInjectionIn_aleph2In_aleph1In (M := N.carrier) ?_
    exact hasInjectionIn_trans aleph2In_mem (powersetIn_mem omega_mem) aleph1In_mem
      (h2.symm ▸ hr) hc
  let F := ZFSet.sUnion (genericSet Q H)
  have hF : F ∈ M₁.carrier := sUnion_mem (genericSet_mem_genericExtension Q hH.toIsFilter)
  have hFm {T : ZFSet.{u}} : T ∈ F ↔ ∃ c ∈ H, T ∈ c := by
    simp only [F, ZFSet.mem_sUnion, mem_genericSet fun _ h ↦ hH.subset h]
  have hfam {c : ZFSet.{u}} (hc : c ∈ H) := mem_familiesIn.mp (hH.subset hc : c ∈ familiesIn _)
  have htree {T : ZFSet.{u}} (hT : T ∈ F) : IsTree T := by
    obtain ⟨c, hc, hT⟩ := hFm.mp hT
    exact (mem_treesIn.mp ((hfam hc).1.2.1 hT)).2
  refine ⟨F, h1N hF, ?_, fun T hT ↦ htree hT, fun S hS T hT hne ↦ ?_, fun s hs b hb ↦ ?_,
    fun x hx ↦ ?_⟩
  · have hi : HasInjectionIn M₁.carrier F (aleph1In M₁.carrier) := by
      refine hasInjectionIn_trans hF (powersetIn_mem hB) aleph1In_mem
        (hasInjectionIn_of_subset hF fun T hT ↦ (mem_powersetIn hB).mpr
          ⟨TransitiveModel.trans hF hT, (htree hT).1⟩) ?_
      exact hasInjectionIn_trans (powersetIn_mem hB) (powersetIn_mem omega_mem) aleph1In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hB omega_mem isCountableIn_rndBinSeqs) hCH
    obtain ⟨f, hf, hfi⟩ := hi
    exact ⟨f, h1N hf, h1.symm ▸ hfi⟩
  · obtain ⟨c, hc, hS⟩ := hFm.mp hS
    obtain ⟨d, hd, hT⟩ := hFm.mp hT
    obtain ⟨e, he, hec, hed⟩ := hH.directed hc hd
    exact (hfam he).2.2 S ((familyPoset_le.mp hec).2.2 hS) T ((familyPoset_le.mp hed).2.2 hT) hne
  · refine ⟨constTree s b, hFm.mpr ⟨_, hH.one_mem, mem_constTreesIn.mpr ⟨s, hs, b, hb, rfl⟩⟩,
      fun t ht ↦ mem_constTree.trans (and_iff_right ht)⟩
  obtain ⟨hxN, hxf⟩ := mem_cantorRealsIn.mp hx
  obtain ⟨R, hR₁, hRs, hRc, hR⟩ := exists_relation M₁ P₁ hccc hG hxN
  have hR₀ : R ∈ M₀.carrier := mem_of_countable M₀ Q hQ hH (prod_mem hB P₀.P_mem) hR₁
    (hP' ▸ hRs) hRc
  let W := ZFSet.sep (fun q ↦ Clash P₁.P P₁.le R q ∨ ∃ K ∈ F, Block P₁.P P₁.le R q K) P₁.P
  have hW : W ∈ M₁.carrier := sep_mem ((clash_def 1 2 3 0 5).or
      (PureDelta0.bex 4 (block_def 2 1 0 6)))
    [P₁.P, P₁.le, R, F, rndBinSeqs] (by simp [P₁.P_mem, P₁.le_mem, hR₁, hF, hB]) P₁.P_mem
  have hd : P₁.IsDense W := by
    intro p hp
    obtain ⟨c, hc, q, hq, hqp, h⟩ := exists_family M₀ P₀
      (fun G hG ↦ randomPoset_omega_omega_bounding M₀ hκ₀ hωκ hG) hH hR₀ (hP' ▸ hp)
    rw [← hP', ← hle'] at h
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hP'.symm ▸ hq, h.imp_right fun ⟨K, hK, hb⟩ ↦
      ⟨K, hFm.mpr ⟨c, hc, hK⟩, hb⟩⟩, ?_⟩
    change ZFSet.pair q p ∈ P₁.le
    exact hle'.symm ▸ hqp
  obtain ⟨q, hq, hqW⟩ := hG.meets_dense W hW hd
  rcases (ZFSet.mem_sep.mp hqW).2 with ⟨s, hs, s', hs', hdom, hn, ⟨t, ht, hst, hqt⟩, t', ht',
    hst', hqt'⟩ | ⟨K, hK, hb⟩
  · have h₁ := (hR s hs).mpr ⟨t, hG.upward hq ht hqt, hst⟩
    have h₂ := (hR s' hs').mpr ⟨t', hG.upward hq ht' hqt', hst'⟩
    refine (hn fun p hp ↦ ?_).elim
    obtain ⟨n, _, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨a, _, v, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    obtain ⟨v', hv'⟩ := mem_dom.mp (hdom a (mem_dom.mpr ⟨v, hp⟩))
    have hxF := isFunction_of_isFunc hxf
    have he : v = v' :=
      (apply_eq_of_mem hxF (h₁ hp)).symm.trans (apply_eq_of_mem hxF (h₂ hv'))
    exact he ▸ hv'
  · refine ⟨K, hK, fun s hs hsx ↦ ?_⟩
    by_contra hsK
    obtain ⟨t, ht, hst⟩ := (hR s hs).mp hsx
    obtain ⟨r, hr, hrq, hrt⟩ := hG.directed hq ht
    exact hb s hs hsK t (hG.subset ht) hst ⟨r, hG.subset hr, hrq, hrt⟩

end TopologyByExample.Forcing.ClosedPartition
