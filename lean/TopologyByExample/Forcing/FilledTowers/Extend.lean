/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Merge
import all TopologyByExample.Forcing.TowerAutomorphisms.Names
import TopologyByExample.Forcing.TowerAutomorphisms.Extend
import TopologyByExample.Forcing.FilledTowers.Amalgam
import TopologyByExample.Forcing.FilledTowers.Follow
import TopologyByExample.Forcing.FilledTowers.Good

/-!
# Extending normal conditions of iterations with tower forcings

New promises can be added to a normal condition without changing its stems. A normal condition can
be merged with a condition `p` of smaller height if their supports have only the last coordinate and
coordinates below `β` in common, the restriction of `p` to `β` is weaker, and the last stem keeps
the promises of `p` with levels below `β`.

The last hypothesis can be ensured by a promise: if the last stem keeps the set named by `ν'` of a
promise at the stage `μ`, and `ν` names a set with the same numbers below the height of the stem,
then the last stem, continued by the permutation of the stage `μ`, keeps the set named by `ν`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}}
  {α β γ η ζ ν p r z E L L' Lz : ZFSet.{u}} {n k : ℕ}

/-- The order of a stage depends only on the stems and promises. -/
theorem Rel.of_eq {a b : ZFSet.{u}} (hs : D.st β a = D.st β b) (hp : D.pr β a = D.pr β b) :
    Rel D K β a b := by
  have h := Rel.refl (D := D) K β a
  unfold Rel Act Ext at h ⊢
  rw [hs, hp] at h ⊢
  exact h

/-- A condition in the generic filter decides the sets named in finitely many promises below a given
number. -/
theorem exists_agree (ok : D.Ok N.carrier) (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hL : L ∈ D.X) (n : ℕ) :
    ∃ u ∈ K, ∀ K', IsGeneric (B.poset hα) K' → u ∈ K' → ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ∀ i < n,
      (i ∈ ev K' ν ↔ i ∈ ev K ν) := by
  obtain ⟨u, hu, h⟩ := exists_forces_all hK ((ok.finite L hL).prod (Set.finite_lt_nat n))
    (Φ := fun s K' ↦ ∀ ζ ν, s.1 = ZFSet.pair ζ ν → (s.2 ∈ ev K' ν ↔ s.2 ∈ ev K ν)) (by
      rintro ⟨x, i⟩ ⟨hx, -⟩
      obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L hL x hx
      obtain ⟨u, hu, h⟩ := exists_decides hα hK
        (trans (trans (trans (trans ok.X_mem hL) hx) (show {ζ, ν} ∈ ZFSet.pair ζ ν by
          simp [ZFSet.pair])) (show ν ∈ ({ζ, ν} : ZFSet.{u}) by simp)) i
      refine ⟨u, hu, fun K' hK' huK ζ' ν' he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h K' hK' huK)
  exact ⟨u, hu, fun K' hK' huK ζ ν hx i hi ↦ h K' hK' huK (_, i) ⟨hx, hi⟩ ζ ν rfl⟩

/-- Promises can be added to a normal condition without changing the restrictions to stages below
which the new promises are not used. -/
theorem exists_more_promises (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hp : p ∈ fsDomain N.carrier α) (hnp : NormalAt D k L p) (hE : E ∈ D.X)
    (hEp : ∀ ζ ν, ZFSet.pair ζ ν ∈ E → ζ ∈ dom p) :
    ∃ q ∈ fsDomain N.carrier α, NormalAt D k (L ∪ E) q ∧ (B.poset hα).Le q p ∧
      (∀ x, x ∈ dom q ↔ x ∈ dom p) ∧
      (∀ γ ∈ dom p, γ ∈ D.T → D.st γ (apply q γ) = D.st γ (apply p γ)) ∧
      ∀ β, ∀ hβ : B.Index β, β ⊆ α →
        (∀ ζ ν, ZFSet.pair ζ ν ∈ E → ∀ γ ∈ β, γ ∈ D.T → ζ ∉ γ) →
          (B.poset hβ).Le (restrict p β) (restrict q β) := by
  obtain ⟨hpf, hf, hs, ha⟩ := cond_spec hα hp
  obtain ⟨q, hq, hd, hnq, hst, hfr⟩ := exists_normal ok hα (S := {γ | γ ∈ dom p}) hf
    (fun _ h ↦ hs h) hnp.prev (fun γ ↦ D.st γ (apply p γ)) hnp.stem (fun γ ↦ apply p γ)
    (fun γ hγ _ ↦ (ha γ hγ).1) (ok.union L hnp.mem E hE) fun ζ ν hx ↦
      (ZFSet.mem_union.mp hx).elim (hnp.level ζ ν) (hEp ζ ν)
  have hdq : dom p ⊆ dom q := fun x hx ↦ (hd x).mpr hx
  refine ⟨q, hq, hnq, (below_of_same ok ht hα (fun _ _ _ _ hT ↦ good ok ht hT) hq hnq hnp hdq
    (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) hst hfr).le ht hα hq hp, hd, hst,
    fun β hβ hβα hEβ ↦ ?_⟩
  refine le_of_rel hβ ht (Book.restrict_mem_domain hα hβ hβα hp)
    (Book.restrict_mem_domain hα hβ hβα hq) (fun γ hγ ↦ ?_) fun γ hγ _ K hK _ ↦ ?_
  · obtain ⟨h1, h2⟩ := mem_dom_restrict.mp hγ
    exact mem_dom_restrict.mpr ⟨(hd γ).mp h1, h2⟩
  · obtain ⟨h1, h2⟩ := mem_dom_restrict.mp hγ
    have h1p := (hd γ).mp h1
    rw [apply_restrict hpf h1p h2, apply_restrict (cond_spec hα hq).1 h1 h2]
    by_cases hT : γ ∈ D.T
    swap
    · rw [hfr γ h1p hT]
      exact Rel'.refl hK (ha γ h1p).1
    refine ⟨fun _ ↦ Rel.of_eq (hst γ h1p hT).symm ?_, fun h ↦ (h hT).elim⟩
    rw [hnp.prom γ h1p hT, hnq.prom γ h1 hT]
    refine ZFSet.ext fun x ↦ ⟨fun h ↦ low_mono (fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)) h,
      fun h ↦ ?_⟩
    obtain ⟨hx, ζ, hζ, ν, rfl⟩ := ZFSet.mem_sep.mp h
    refine pair_mem_low.mpr ⟨(ZFSet.mem_union.mp hx).resolve_right fun h ↦ ?_, hζ⟩
    exact hEβ ζ ν h γ h2 hT hζ

section Merge

variable (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
  (hηT : η ∈ D.T) (hβ : B.Index β) (hβη : β ⊆ η)

include ok ht hη hηT hβ hβη

/-- Merging a normal condition `r` with a condition `p` whose support has only `η` and coordinates
below `β` in common with the one of `r`. -/
theorem merge_top (hp : p ∈ fsDomain N.carrier (insert η η))
    (hr : r ∈ fsDomain N.carrier (insert η η)) (hnp : NormalAt D k L p) (hnr : NormalAt D n L' r)
    (hηp : η ∈ dom p) (hηr : η ∈ dom r) (hcom : ∀ γ ∈ dom p, γ ∈ dom r → γ ∈ β ∨ γ = η)
    (hle : (B.poset (B.index_succ hη)).Le r (restrict p β))
    (hst : ∀ i j, D.st η (apply p η) i j → D.st η (apply r η) i j)
    (hlast : ∀ K, IsGeneric (B.poset (B.index_succ hη)) K → r ∈ K → ∀ ζ ν, ZFSet.pair ζ ν ∈ L →
      ζ ∈ β → Follows k (D.st η (apply r η)) (tow D K ζ) (ev K ν)) :
    ∃ t ∈ fsDomain N.carrier (insert η η), (B.poset (B.index_succ hη)).Le t p ∧
      (B.poset (B.index_succ hη)).Le t r := by
  have hα := B.index_succ hη
  have ho := B.index_ordinal hα
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβη h)
  have hgα : ∀ γ ∈ insert η η, γ ∈ D.T → B.Good γ := fun _ _ hT ↦ good ok ht hT
  have hdp := (cond_spec hα hp).2.2.1
  have hp0 := Book.domain_mono hα hβ hβα (Book.restrict_mem_domain hα hβ hβα hp)
  have hn0 := normal_restrict hα ok hnp hp hβ
  have hr0 : restrict (restrict p β) (insert η η) = restrict p β :=
    restrict_of_mem hβ (Book.restrict_mem_domain hα hβ hβα hp) hβα
  -- the coordinates below `β`
  have hsmall {γ : ZFSet.{u}} (hγ : γ ∈ dom p) (hγβ : γ ∈ β) (hT : γ ∈ D.T)
      {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset hα) K) (hrK : r ∈ K) :
      (∀ i j, D.st γ (apply p γ) i j → D.st γ (apply r γ) i j) ∧
        ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ →
          Follows k (D.st γ (apply r γ)) (tow D K ζ) (ev K ν) := by
    have h := ext_of_le ok ht hα hgα hα (fun _ h ↦ h) hp0 hn0 (hr0.symm ▸ hle)
      (mem_dom_restrict.mpr ⟨hγ, hγβ⟩) (hβα hγβ) hT hK hrK
    rw [apply_restrict (cond_spec hα hp).1 hγ hγβ] at h
    exact ⟨h.1, fun ζ ν hx hζ ↦ h.2 ζ ν (pair_mem_low.mpr
      ⟨hx, (B.index_ordinal hβ).isTransitive _ hγβ hζ⟩) hζ⟩
  -- generic filters of earlier stages
  have hext {γ ζ ν : ZFSet.{u}} {f : ℕ → ℕ → Prop} (hT : γ ∈ D.T) (hγ : γ ∈ aleph2In N.carrier)
      (hγα : γ ∈ insert η η) (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ γ) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hγ)) K) (hrK : restrict r γ ∈ K)
      (h : ∀ K, IsGeneric (B.poset hα) K → r ∈ K → Follows k f (tow D K ζ) (ev K ν)) :
      Follows k f (tow D K ζ) (ev K ν) := by
    have hs := B.subset_of_mem hα hγα
    obtain ⟨K', hK', hrK', rfl⟩ := Book.exists_extend hα (B.index_lt hγ) hs hK hr hrK
    exact (follows_res ok hα hK' (B.index_lt hγ) hs (ok.closed γ hT) hnp.mem hx hζ).mpr
      (h K' hK' hrK')
  have hζη {γ ζ ν : ZFSet.{u}} (hγ : γ ∈ dom p) (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ γ)
      (hζr : ζ ∈ dom r) : ζ ∈ β := by
    refine (hcom ζ (hnp.level ζ ν hx) hζr).resolve_right ?_
    rintro rfl
    rcases ZFSet.mem_insert_iff.mp (hdp hγ) with rfl | h
    · exact ZFSet.mem_irrefl _ hζ
    · exact ZFSet.mem_asymm h hζ
  obtain ⟨t, htd, -, -, htp, htr, -, -, -⟩ := merge ok ht hα
    (fun _ _ _ _ hT ↦ good ok ht hT) hp hr hnp hnr (G := D.st η (apply r η))
    (hnr.stem η hηr hηT) ((hnp.stem η hηp hηT).cut.mono hst)
    (fun γ hγ hγr hT i j h ↦ by
      rcases hcom γ hγ hγr with hγβ | rfl
      · obtain ⟨K, hK, hrK⟩ := exists_generic N (B.poset hα) hr
        exact (hsmall hγ hγβ hT hK hrK).1 i j h
      · exact hst i j h)
    (fun γ hγ hγr hT ζ ν hx hζ hζr hγ2 K hK hrK ↦ by
      refine hext hT hγ2 (hdp hγ) hx hζ hK hrK fun K hK hrK ↦ ?_
      rcases hcom γ hγ hγr with hγβ | rfl
      · exact (hsmall hγ hγβ hT hK hrK).2 ζ ν hx hζ
      · exact hlast K hK hrK ζ ν hx (hζη hγ hx hζ hζr))
    (fun γ hγ hγr hT ζ ν hx hζ hζr i _ j h ↦ by
      rcases hcom γ hγ hγr with hγβ | rfl
      · exact (hζr (dom_of_le hα hle (mem_dom_restrict.mpr ⟨hnp.level ζ ν hx,
          (B.index_ordinal hβ).isTransitive _ hγβ hζ⟩))).elim
      · exact h)
    (fun γ hγ _ hT ζ ν hx hζ hζr hγ2 K hK hrK ↦
      hext hT hγ2 (hdp hγ) hx hζ hK hrK fun K hK hrK ↦ hlast K hK hrK ζ ν hx (hζη hγ hx hζ hζr))
    (fun γ hγ hγr hT hγ2 K hK hrK ↦ by
      rcases hcom γ hγ hγr with hγβ | rfl
      · have h := rel'_of_le (hα := hα) ht hgα hle (mem_dom_restrict.mpr ⟨hγ, hγβ⟩) hγ2 hK hrK
        rwa [apply_restrict (cond_spec hα hp).1 hγ hγβ] at h
      · exact (hT hηT).elim)
  exact ⟨t, htd, htp.le ht hα htd hp, htr.le ht hα htd hr⟩

end Merge

/-- The last stem of `r`, continued by the permutation of the stage `μ`, keeps the set named by `ν`,
if it keeps a set with the same numbers below the height of `r`. -/
theorem follows_glue_tow (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hK : IsGeneric (B.poset hα) K) {μ ν' : ZFSet.{u}} {m : ℕ} (hμ : μ ∈ α) (hμT : μ ∈ D.T)
    {f G : ℕ → ℕ → Prop} (hf : IsStem n f) (hG : IsStem m G) (hGn : Cut G n) (hfk : Cut f k)
    (hGt : ∀ i j, G i j → tow D K μ i j) (hF : Follows k f (tow D K μ) (ev K ν'))
    (hag : ∀ i < n, i ∈ ev K ν' ↔ i ∈ ev K ν) (hμk : Cut (tow D K μ) k)
    (hζ : Follows k (tow D K μ) (tow D K ζ) (ev K ν)) :
    Follows k (glue n f G) (tow D K ζ) (ev K ν) := by
  have hi := tow_inj ok ht hα hK hμ hμT
  have hcn : Cut (tow D K μ) n := hGn.mono hGt
  have h1 : Follows k f (tow D K μ) (ev K ν) := hF.congr_set hf hi hcn hag
  have hgi := (hf.glue hG hGn).toInj
  have h2 : Follows n (glue n f G) (tow D K μ) (ev K ν) :=
    follows_of_ge hi hcn fun i hin x h ↦ h.elim (fun h ↦ absurd (hf.lt h).1 (by omega))
      fun h ↦ hGt i x h.2
  exact (h1.trans h2 hf (fun _ _ h ↦ .inl h) hgi).comp hζ hgi hi
    (tow_surjective ok ht hα hK hμ hμT) (hfk.mono fun _ _ h ↦ .inl h) hμk

end TopologyByExample.Forcing.MixedTower
