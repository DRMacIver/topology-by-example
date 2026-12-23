/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TowerAutomorphisms.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Good
import TopologyByExample.Forcing.TowerAutomorphisms.Follow
import TopologyByExample.Forcing.TowerAutomorphisms.Names
import TopologyByExample.Forcing.TowerAutomorphisms.Swap

/-!
# Genericity of one permutation of the tower over the previous stage

The permutation of the stage `ζ = β + 1` is generic over the extension by the stages before `ζ`. We
formulate this for sets of codes in that extension. A set of codes meets the filter if each stem `g`
has a continuation with a code in the set in which one value is exchanged against the permutation of
the stage `β`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G : Set ZFSet.{u}} {β ζ Δ : ZFSet.{u}}

/-- A set of codes in the extension by the stages before `ζ` which is dense in the order of the
stage `ζ` contains the last coordinate of a condition in the generic filter. -/
theorem exists_mem_of_dense (ht : IsTower D B) (hζ : ζ ∈ aleph2In N.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hζ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hζ)) (B.res G ζ)) (hΔ : Δ ∈ (N.extend _ hK).carrier)
    (hΔs : Δ ⊆ aleph1In N.carrier)
    (hd : ∀ a ∈ aleph1In N.carrier, ∃ b ∈ Δ, Rel D (B.res G ζ) ζ b a) :
    ∃ q ∈ G, ζ ∈ dom q ∧ apply q ζ ∈ Δ := by
  have hα := B.index_succ hζ
  have hγ := B.index_lt hζ
  have hs : ζ ⊆ insert ζ ζ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hζN := B.index_mem hγ
  have hP := fsDomain_mem (M := N.carrier) hζN
  have hle := (B.poset hα).le_mem
  obtain ⟨E, hE, hmono, hEΔ⟩ := exists_decisions N _ hK hΔ hW
  let Q (q : ZFSet.{u}) : Prop := ∃ b ∈ aleph1In N.carrier, ZFSet.pair ζ b ∈ q ∧
    ∃ t ∈ fsDomain N.carrier ζ, ZFSet.pair t b ∈ E ∧ ZFSet.pair q t ∈ (B.poset hα).le
  have hQ : Definable1 N.carrier Q := by
    simp only [Q]
    zfdef
  obtain ⟨p, hp, hpQ⟩ := hG.exists_or_forall_not hQ
  obtain ⟨q, hq, hd', hqp⟩ := Book.exists_top hζ hG hp
  have hqd := hG.subset hq
  obtain ⟨ha, haq⟩ := Book.dom_apply hα hqd hd'
  rcases hpQ with ⟨b, hb, hbp, t, htd, htE, hpt⟩ | hno
  · have htG := hG.upward hp (Book.domain_mono hα hγ hs htd) hpt
    refine ⟨p, hp, mem_dom.mpr ⟨b, hbp⟩, ?_⟩
    rw [apply_eq_of_mem (cond_spec hα (hG.subset hp)).1 hbp]
    exact (hEΔ b hb).mpr ⟨t, ⟨htG, htd⟩, htE⟩
  exfalso
  obtain ⟨b, hbΔ, hba⟩ := hd _ ha
  have hb := hΔs hbΔ
  obtain ⟨t, ht', htE⟩ := (hEΔ b hb).mp hbΔ
  obtain ⟨u, hu, huF⟩ := Book.exists_forces_rel hζ hK ((ht ζ hζ _ hK b hb _ ha).mpr hba)
  have hrq := Book.restrict_mem_res hα hγ hs hG hq
  obtain ⟨w₁, hw₁, h1, h2⟩ := hK.directed ht' hu
  obtain ⟨w, hw, h3, h4⟩ := hK.directed hw₁ hrq
  have hwd := hK.subset hw
  have hle' := Book.insert_le hζ hwd hb hqd h4 fun _ _ s hs hsw ↦ huF s hs
    ((B.poset hγ).le_trans hsw ((B.poset hγ).le_trans h3 h2))
  have htd := hK.subset ht'
  have hrt : (B.poset hα).Le (insert (ZFSet.pair ζ b) w) t := by
    refine Book.insert_le hζ hwd hb (Book.domain_mono hα hγ hs htd) ?_ fun _ h ↦ ?_
    · have he : restrict t ζ = t := ZFSet.ext fun z ↦ ⟨fun h ↦ (mem_restrict.mp h).1, fun hz ↦ by
        obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (((mem_fsDomain hζN).mp htd).2.1 hz)
        exact mem_restrict.mpr ⟨hz, x, hx, y, rfl⟩⟩
      rw [he]
      exact (B.poset hγ).le_trans h3 h1
    · exact (ZFSet.mem_irrefl _ ((cond_spec hγ htd).2.2.1 h)).elim
  exact hno _ ((B.poset hα).le_trans hle' hqp) ⟨b, hb, ZFSet.mem_insert _ _, t, htd, htE, hrt⟩

/-- The code `a` of a condition of the stage `ζ = β + 1` is weaker than a code whose stem exchanges
one value of the permutation of the stage `β`. -/
private theorem exists_code (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : β ∈ aleph2In N.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_succ hβ)) K) {a : ZFSet.{u}}
    (ha : a ∈ aleph1In N.carrier) (hact : Act D K (insert β β) a) (m : ℕ) :
    ∃ n g, m ≤ n ∧ IsStem n g ∧ Cut (tow D K β) n ∧ ∀ P : Set ℕ, P.Infinite → ∀ v : ℕ → ℕ,
      ∃ (C : ℕ) (s : ℕ → ℕ → Prop) (i j y : ℕ), IsStem C s ∧ (∀ a b, g a b → s a b) ∧
        n ≤ j ∧ j < i ∧ i < C ∧ v j < i ∧ i ∈ P ∧ s i y ∧ tow D K β j y ∧
        (∀ a, n ≤ a → ∀ b x, s a x → tow D K β b x → b < a → a = i) ∧
        ∃ b ∈ aleph1In N.carrier, D.st (insert β β) b = s ∧ Act D K (insert β β) b ∧
          Rel D K (insert β β) b a := by
  have hζ := succ_mem_aleph2In hβ
  have hα := B.index_succ hβ
  have hβα : β ∈ insert β β := ZFSet.mem_insert _ _
  obtain ⟨k, hk, hcoh⟩ := hact
  obtain ⟨hLX, hLl⟩ := ok.prom _ hζ a ha
  set L := D.pr (insert β β) a
  have hinj {γ : ZFSet.{u}} (hγ : γ ∈ insert β β) := tow_inj ok ht hα hK hγ
  have hsur {γ : ZFSet.{u}} (hγ : γ ∈ insert β β) := tow_surjective ok ht hα hK hγ
  have hlev {η ν : ZFSet.{u}} (hx : ZFSet.pair η ν ∈ L) : η ∈ insert β β :=
    (pair_mem_low.mp (hLl.symm ▸ hx)).2
  have hEβ : low (low L β) β = low L β := low_low fun _ h ↦ h
  have hEX := ok.low L hLX β (B.index_lt hβ)
  -- a stem which continues that of `a` and keeps its promises
  obtain ⟨n, g, hn, hg, hgk, hcβ, hgF, hβF⟩ : ∃ n g, max k m ≤ n ∧ IsStem n g ∧
      (∀ i j, D.st (insert β β) a i j → g i j) ∧ Cut (tow D K β) n ∧
      (∀ η ν, ZFSet.pair η ν ∈ L → Follows k g (tow D K η) (ev K ν)) ∧
      ∀ η ν, ZFSet.pair η ν ∈ L → Follows n (tow D K β) (tow D K η) (ev K ν) := by
    have hfol {n : ℕ} (h : ∀ η ν, ZFSet.pair η ν ∈ low L β → Cut (tow D K η) n ∧
        Follows n (tow D K β) (tow D K η) (ev K ν)) (η ν : ZFSet.{u})
        (hx : ZFSet.pair η ν ∈ L) : Follows n (tow D K β) (tow D K η) (ev K ν) := by
      rcases ZFSet.mem_insert_iff.mp (hlev hx) with rfl | hη
      · exact follows_of_sub (hinj hβα) fun _ _ h ↦ h
      · exact (h η ν (pair_mem_low.mpr ⟨hx, hη⟩)).2
    rcases hcoh with h0 | ⟨α, hαζ, hcα, hFα⟩
    · obtain ⟨n, hn, hcβ, -, h⟩ := exists_follows ok ht hα hK hβα hβα hEX hEβ (max k m)
      have hkn : k ≤ n := (le_max_left _ _).trans hn
      exact ⟨n, _, hn, hk.glue (isStem_id n) (cut_id hkn), fun _ _ ↦ .inl, hcβ,
        fun η ν hx ↦ (ZFSet.notMem_empty _ (h0 ▸ hx)).elim, hfol h⟩
    · obtain ⟨n, hn, hcβ, hcn, h⟩ := exists_follows ok ht hα hK hβα hαζ hEX hEβ (max k m)
      have hkn : k ≤ n := (le_max_left _ _).trans hn
      have hck : Cut (fun i j ↦ i < n ∧ tow D K α i j) k := fun i hi ↦
        let ⟨j, hj, h⟩ := hcα i hi; ⟨j, hj, by omega, h⟩
      exact ⟨n, _, hn, hk.glue (isStem_cutoff (hinj hαζ) hcn) hck, fun _ _ ↦ .inl, hcβ,
        fun η ν hx ↦ ((hFα η ν hx).mono fun _ _ h ↦ h.2).glue hk hck, hfol h⟩
  refine ⟨n, g, (le_max_right _ _).trans hn, hg, hcβ, fun P hP v ↦ ?_⟩
  have : Finite {x | x ∈ L} := ok.finite L hLX
  obtain ⟨C, s, i, j, y, hs, hgs, hsc, hcol, h1, h2, h3, h4, h5, h6, h7, h8⟩ :=
    exists_swap (hinj hβα) (fun i ↦ by
      obtain ⟨C, hC, h⟩ := exists_cut ok ht hα hK hβα (i + 1)
      obtain ⟨j, -, h⟩ := h i (by omega)
      exact ⟨j, h⟩) (exists_cut ok ht hα hK hβα) hg hcβ
      (fun (i : ℕ) (x : {x | x ∈ L}) ↦ ∃ η ν, x.val = ZFSet.pair η ν ∧ i ∈ ev K ν) hP v
  obtain ⟨b, hb, hbs, hbp⟩ := ok.surj _ hζ C s hs L hLX hLl
  have hnC : n ≤ C := hs.cut_le (hg.cut.mono hgs)
  have hactb : Act D K (insert β β) b := by
    refine ⟨C, hbs.symm ▸ hs, .inr ⟨β, hβα, hsc C hnC hs.cut, fun η ν hx ↦ ?_⟩⟩
    exact (hβF η ν (hbp ▸ hx)).of_le hnC
  refine ⟨C, s, i, j, y, hs, hgs, h1, h2, h3, h4, h5, h6, h7, h8, b, hb, hbs, hactb, fun _ ↦
    ⟨⟨k, hk, fun i j h ↦ ?_, hbp.symm ▸ fun _ h ↦ h, fun η ν hx ↦ ?_⟩, .inl hactb⟩⟩
  · rw [hbs]
    exact hgs i j (hgk i j h)
  · rw [hbs]
    have hsβ : Follows n s (tow D K β) (ev K ν) := by
      refine ⟨hsc, fun a ha x c hx' hc ↦ ?_⟩
      have h := iff_of_eq (congrFun (hcol a ha c x hx' hc) ⟨_, hx⟩)
      have he (i : ℕ) : (∃ η' ν', ZFSet.pair η ν = ZFSet.pair η' ν' ∧ i ∈ ev K ν') ↔
          i ∈ ev K ν :=
        ⟨fun ⟨_, _, he, h⟩ ↦ (ZFSet.pair_inj.mp he).2 ▸ h, fun h ↦ ⟨η, ν, rfl, h⟩⟩
      exact (he a).symm.trans (h.trans (he c))
    exact (hgF η ν hx).trans (hsβ.comp (hβF η ν hx) hs.toInj (hinj hβα) (hsur hβα)
      (hg.cut.mono hgs) hcβ) hg hgs hs.toInj

/-- **Genericity of the permutation of a successor stage.** Let `Δ` be a set of codes in the
extension by the stages before `ζ = β + 1`. Suppose that for each stem `g` of large height there are
an infinite set `P` and a function `v` such that `Δ` contains all codes of the continuations of `g`
in which, from the height of `g` on, one number `i` of `P` takes a value which the permutation of
the stage `β` takes at a smaller number `j`, where `v j < i`. Then the permutation of the stage `ζ`
contains the stem of a member of `Δ`. -/
theorem exists_stem_mem (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : β ∈ aleph2In N.carrier)
    (hG : IsGeneric (B.poset (B.index_succ (succ_mem_aleph2In hβ))) G)
    (hK : IsGeneric (B.poset (B.index_succ hβ)) (B.res G (insert β β)))
    (hΔ : Δ ∈ (N.extend _ hK).carrier) (hΔs : Δ ⊆ aleph1In N.carrier) (m : ℕ)
    (hd : ∀ n g, m ≤ n → IsStem n g → ∃ P : Set ℕ, P.Infinite ∧ ∃ v : ℕ → ℕ,
      ∀ (C : ℕ) (s : ℕ → ℕ → Prop) (i j y : ℕ), IsStem C s → (∀ a b, g a b → s a b) →
        n ≤ j → j < i → i < C → v j < i → i ∈ P → s i y → tow D G β j y →
        (∀ a, n ≤ a → ∀ b x, s a x → tow D G β b x → b < a → a = i) →
        ∀ b ∈ aleph1In N.carrier, D.st (insert β β) b = s → b ∈ Δ) :
    ∃ b ∈ Δ, ∃ C, IsStem C (D.st (insert β β) b) ∧
      ∀ i j, D.st (insert β β) b i j → tow D G (insert β β) i j := by
  have hζ := succ_mem_aleph2In hβ
  have hα := B.index_succ hζ
  have hζα : insert β β ∈ insert (insert β β) (insert β β) := ZFSet.mem_insert _ _
  have hs : insert β β ⊆ insert (insert β β) (insert β β) :=
    fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hNV : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h0 : ∅ ∈ aleph1In N.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have htow : tow D (B.res G (insert β β)) β = tow D G β :=
    (agree_res hα ok hG (B.index_lt hζ) hs).tow β (ZFSet.mem_insert _ _)
  obtain ⟨hz1, hz2⟩ := ok.zero _ hζ
  -- the members of `Δ` which are conditions with nonempty stem
  have hrel : B.rel hζ (B.res G (insert β β)) ∈ (N.extend _ hK).carrier :=
    fsEvalRel_mem_ext hNV (Book.name_mem hζ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hWV := hNV hW
  have h0V := hNV (empty_mem N.carrier)
  obtain ⟨q, hq, hqd, hqΔ⟩ := exists_mem_of_dense (Δ := ZFSet.sep (fun b ↦
    ZFSet.pair ∅ b ∉ B.rel hζ (B.res G (insert β β))) Δ) ht hζ hG hK
      (sep_mem_of_definable (by zfdef) hΔ) (fun _ h ↦ hΔs (ZFSet.mem_sep.mp h).1) fun a ha ↦ by
    obtain ⟨a', ha', hact, haa⟩ : ∃ a' ∈ aleph1In N.carrier,
        Act D (B.res G (insert β β)) (insert β β) a' ∧
          ∀ b, Rel D (B.res G (insert β β)) (insert β β) b a' →
            Rel D (B.res G (insert β β)) (insert β β) b a := by
      by_cases hact : Act D (B.res G (insert β β)) (insert β β) a
      · exact ⟨a, ha, hact, fun _ h ↦ h⟩
      · exact ⟨∅, h0, ⟨0, isStem_zero hz1, .inl hz2⟩, fun _ _ h ↦ (hact h).elim⟩
    obtain ⟨n, g, hn, hg, -, h⟩ := exists_code ok ht hβ hK ha' hact m
    obtain ⟨P, hP, v, hv⟩ := hd n g hn hg
    obtain ⟨C, s, i, j, y, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, b, hb, hbs, hactb, hba⟩ :=
      h P hP v
    rw [htow] at h9 h10
    refine ⟨b, ZFSet.mem_sep.mpr ⟨hv C s i j y h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 b hb hbs,
      fun h ↦ ?_⟩, haa b hba⟩
    obtain ⟨⟨_, -, h, -⟩, -⟩ := (ht _ hζ _ hK _ h0 _ hb).mp h hactb
    exact hz1 i y (h i y (hbs.symm ▸ h8))
  obtain ⟨hqΔ, hqr⟩ := ZFSet.mem_sep.mp hqΔ
  have hqW := hΔs hqΔ
  refine ⟨_, hqΔ, (ok.stem _ hζ _ hqW).imp fun C hC ↦ ⟨hC, fun i j hij ↦ ?_⟩⟩
  have hact : Act D G (insert β β) (apply q (insert β β)) := by
    by_contra hno
    have h1 := ok.prom _ hζ _ h0
    have h2 := ok.prom _ hζ _ hqW
    exact hqr ((ht _ hζ _ hK _ h0 _ hqW).mpr ((agree_res hα ok hG (B.index_lt hζ) hs).symm.rel
      h1.1 h1.2 h2.1 h2.2 fun h ↦ (hno h).elim))
  obtain ⟨r, hr, hrq, n, -, L, hL⟩ := exists_normal_mem ok ht hα hG hq 0
  have hrel := rel_of_le hα ok ht hG (fun γ hγ ↦ good ok ht (B.index_subset hα hγ)) hrq hr hqd
  obtain ⟨⟨_, -, h, -⟩, -⟩ := hrel hact
  exact hL.sub_tow hr (dom_of_le hα hrq hqd) i j (h i j hij)

end TopologyByExample.Forcing.Tower
