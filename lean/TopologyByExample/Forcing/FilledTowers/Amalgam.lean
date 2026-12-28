/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Amalgam
public import TopologyByExample.Forcing.FilledTowers.Merge

/-!
# Amalgamation of normal conditions with the same last stem

Consider finitely many normal conditions of the same height with the same stem at their last
coordinate `η`, which belongs to `D.T`, and let `β` be an earlier stage which contains all other
coordinates common to two supports, such that the names of promises of levels before `β` use only
conditions of the stage `β`. If their restrictions to `β` have a common stronger normal
condition `z`, and some stem `G` keeps their promises of levels below `β`, then all the conditions
have a common stronger condition. It is obtained by merging `z` with one condition after the other,
where all stems at coordinates from `β` on are continued by `G`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}}
  {α β γ η ζ ν p r z L L' Lz : ZFSet.{u}} {n k : ℕ}

/-- The order at each coordinate passes to restrictions. -/
theorem Below.restrict (h : Below D B r p) (hα : B.Index α) (hr : r ∈ fsDomain N.carrier α)
    (hp : p ∈ fsDomain N.carrier α) (hγ : B.Index γ) :
    Below D B (Forcing.restrict r γ) (Forcing.restrict p γ) := by
  refine ⟨fun x hx ↦ ?_, fun x hx hx2 K hK hrK ↦ ?_⟩ <;> obtain ⟨h1, h2⟩ := mem_dom_restrict.mp hx
  · exact mem_dom_restrict.mpr ⟨h.dom h1, h2⟩
  · rw [restrict_restrict_of_subset ((B.index_ordinal hγ).isTransitive _ h2)] at hrK
    rw [apply_restrict (cond_spec hα hr).1 (h.dom h1) h2, apply_restrict (cond_spec hα hp).1 h1 h2]
    exact h.rel x h1 hx2 K hK hrK

/-- Restrictions of generic filters agree with them, in terms of following. -/
theorem follows_res (ok : D.Ok N.carrier) (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hγ : B.Index γ) (hs : γ ⊆ α) (hc : D.Closed N.carrier γ) (hL : L ∈ D.X)
    (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ γ)
    {f : ℕ → ℕ → Prop} : Follows k f (tow D (B.res K γ) ζ) (ev (B.res K γ) ν) ↔
      Follows k f (tow D K ζ) (ev K ν) := by
  have h := agree_res hα ok hK hγ hs hc
  rw [h.tow ζ hζ, h.ev L hL ζ hζ ν hx]

section

variable (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : B.Index β)
  (hgβ : ∀ γ ∈ β, γ ∈ D.T → B.Good γ) (hα : B.Index α) (hβα : β ⊆ α)

include ok ht hgβ hα hβα

/-- A condition below the restriction of a normal condition extends its stems and keeps its
promises. -/
theorem ext_of_le (hp : p ∈ fsDomain N.carrier α) (hnp : NormalAt D k L p)
    (hzp : (B.poset hβ).Le z (restrict p β)) (hγ : γ ∈ dom p) (hγβ : γ ∈ β)
    (hT : γ ∈ D.T) (hK : IsGeneric (B.poset hβ) K) (hzK : z ∈ K) :
    (∀ i j, D.st γ (apply p γ) i j → D.st γ (apply z γ) i j) ∧
      ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ →
        Follows k (D.st γ (apply z γ)) (tow D K ζ) (ev K ν) := by
  have hpr := Book.restrict_mem_domain hα hβ hβα hp
  have hpK : restrict p β ∈ K := hK.upward hzK hpr hzp
  have hd : γ ∈ dom (restrict p β) := mem_dom_restrict.mpr ⟨hγ, hγβ⟩
  have hn := normal_restrict hα ok hnp hp hβ
  have hr := rel_of_le hβ ok ht hK hgβ hzp hzK hd hT
  have ha : apply (restrict p β) γ = apply p γ := apply_restrict (cond_spec hα hp).1 hγ hγβ
  obtain ⟨⟨k', hk', h1, -, h3⟩, -⟩ := hr (hn.act ok ht hβ hgβ hK hpK hd hT)
  rw [ha] at hk' h1 h3
  obtain rfl := (hnp.stem γ hγ hT).unique hk'
  refine ⟨h1, fun ζ ν hx hζ ↦ h3 ζ ν ?_⟩
  rw [hnp.prom γ hγ hT]
  exact pair_mem_low.mpr ⟨hx, hζ⟩

/-- The same for generic filters of an earlier stage. -/
private theorem ext_of_le' (hz : z ∈ fsDomain N.carrier β) (hp : p ∈ fsDomain N.carrier α)
    (hnp : NormalAt D k L p) (hzp : (B.poset hβ).Le z (restrict p β)) (hγ : γ ∈ dom p)
    (hγβ : γ ∈ β) (hT : γ ∈ D.T) (hγ2 : γ ∈ aleph2In N.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hγ2)) K) (hzK : restrict z γ ∈ K) (hx : ZFSet.pair ζ ν ∈ L)
    (hζ : ζ ∈ γ) : Follows k (D.st γ (apply z γ)) (tow D K ζ) (ev K ν) := by
  have hs := B.subset_of_mem hβ hγβ
  obtain ⟨K', hK', hzK', rfl⟩ := Book.exists_extend hβ (B.index_lt hγ2) hs hK hz hzK
  exact (follows_res ok hβ hK' (B.index_lt hγ2) hs (ok.closed γ hT) hnp.mem hx hζ).mpr
    ((ext_of_le ok ht hβ hgβ hα hβα hp hnp hzp hγ hγβ hT hK' hzK').2 ζ ν hx hζ)

/-- The stems of a condition below the restriction of a normal condition extend its stems. -/
theorem stem_sub (hz : z ∈ fsDomain N.carrier β) (hp : p ∈ fsDomain N.carrier α)
    (hnp : NormalAt D k L p) (hzp : (B.poset hβ).Le z (restrict p β)) (hγ : γ ∈ dom p)
    (hγβ : γ ∈ β) (hT : γ ∈ D.T) (i j : ℕ) (h : D.st γ (apply p γ) i j) :
    D.st γ (apply z γ) i j := by
  obtain ⟨K, hK, hzK⟩ := exists_generic N (B.poset hβ) hz
  exact (ext_of_le ok ht hβ hgβ hα hβα hp hnp hzp hγ hγβ hT hK hzK).1 i j h

omit ok ht hgβ hα hβα in
private theorem subset_of_notMem (hβ : B.Index β) (hγ : B.Index γ) (h : γ ∉ β) : β ⊆ γ := by
  rcases (B.index_ordinal hβ).mem_trichotomous (B.index_ordinal hγ) with h' | rfl | h'
  · exact (B.index_ordinal hγ).isTransitive _ h'
  · exact fun _ h ↦ h
  · exact (h h').elim

omit ok hα hβα in
/-- The order at the coordinates of a condition below a restriction. -/
private theorem rel_free (hα : B.Index α) (hp : p ∈ fsDomain N.carrier α)
    (hzp : (B.poset hβ).Le z (restrict p β)) (hγ : γ ∈ dom p) (hγβ : γ ∈ β)
    (hγ2 : γ ∈ aleph2In N.carrier) (hK : IsGeneric (B.poset (B.index_lt hγ2)) K)
    (hzK : restrict z γ ∈ K) : Rel' D B hγ2 K (apply z γ) (apply p γ) := by
  have h := rel'_of_le (hα := hβ) ht hgβ hzp (mem_dom_restrict.mpr ⟨hγ, hγβ⟩) hγ2 hK hzK
  rwa [apply_restrict (cond_spec hα hp).1 hγ hγβ] at h

end

/-- At each coordinate the order of conditions is transitive. -/
theorem Below.trans (ok : D.Ok N.carrier) (ht : IsTower D B) (hα : B.Index α)
    {q : ZFSet.{u}} (hr : r ∈ fsDomain N.carrier α) (hq : q ∈ fsDomain N.carrier α)
    (h : Below D B r q) (h' : Below D B q p) : Below D B r p := by
  refine ⟨fun _ hγ ↦ h.dom (h'.dom hγ), fun γ hγ hγ2 K hK hrK ↦ ?_⟩
  have hγq := h'.dom hγ
  have hi := B.index_lt hγ2
  have hs := B.subset_of_mem hα ((cond_spec hα hq).2.2.1 hγq)
  have hrd := Book.restrict_mem_domain hα hi hs hr
  have hqd := Book.restrict_mem_domain hα hi hs hq
  exact (h.rel γ hγq hγ2 K hK hrK).trans ok hK ((cond_spec hα hr).2.2.2 γ (h.dom hγq)).1
    (h'.rel γ hγ hγ2 K hK (hK.upward hrK hqd ((h.restrict hα hr hq hi).le ht hi hrd hqd)))

/-- At each coordinate the order of conditions is reflexive. -/
theorem Below.refl (hα : B.Index α) (hr : r ∈ fsDomain N.carrier α) : Below D B r r :=
  ⟨fun _ h ↦ h, fun γ hγ _ _ hK _ ↦ Rel'.refl hK ((cond_spec hα hr).2.2.2 γ hγ).1⟩

/-- Amalgamation of finitely many normal conditions `p 0, …, p (m - 1)` with the same height and
the same last stem `s`. The stems of `z` are kept, and all other stems are continued by `G`. -/
theorem amalgam (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
    (hηT : η ∈ D.T) (hg : ∀ γ ∈ η, γ ∈ D.T → B.Good γ) (hβ : B.Index β) (hβη : β ⊆ η)
    (hβc : D.Closed N.carrier β) (hz : z ∈ fsDomain N.carrier β) (hnz : NormalAt D n Lz z)
    {s G : ℕ → ℕ → Prop}
    (hG : IsStem n G) (hc : Cut G k) (hs : IsStem k s) {p L : ℕ → ZFSet.{u}} (m : ℕ)
    (hp : ∀ v < m, p v ∈ fsDomain N.carrier (insert η η)) (hnp : ∀ v < m, NormalAt D k (L v) (p v))
    (hηp : ∀ v < m, η ∈ dom (p v)) (hst : ∀ v < m, D.st η (apply (p v) η) = s)
    (hcom : ∀ v < m, ∀ v' < m, v ≠ v' → ∀ γ ∈ dom (p v), γ ∈ dom (p v') → γ ∈ β ∨ γ = η)
    (hzp : ∀ v < m, (B.poset hβ).Le z (restrict (p v) β))
    (hGf : ∀ v < m, ∀ ζ ν, ZFSet.pair ζ ν ∈ L v → ζ ∈ β →
      ∀ K, IsGeneric (B.poset hβ) K → z ∈ K → Follows k G (tow D K ζ) (ev K ν)) :
    ∃ t ∈ fsDomain N.carrier (insert η η), (∃ L', NormalAt D n L' t) ∧ Below D B t z ∧
      (∀ γ ∈ dom z, γ ∈ D.T → D.st γ (apply t γ) = D.st γ (apply z γ)) ∧
      (η ∈ dom t → D.st η (apply t η) = glue k s G) ∧
      (∀ γ ∈ dom t, γ ∈ dom z ∨ ∃ v < m, γ ∈ dom (p v)) ∧ ∀ v < m, Below D B t (p v) := by
  have hα := B.index_succ hη
  have hβα : β ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ (hβη h)
  have ho := B.index_ordinal (B.index_lt hη)
  have hgβ : ∀ γ ∈ β, γ ∈ D.T → B.Good γ := fun γ hγ ↦ hg γ (hβη hγ)
  have hg' : ∀ γ ∈ insert η η, ∀ β ∈ γ, β ∈ D.T → B.Good β := fun γ hγ β hβ ↦ by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    exacts [hg β hβ, hg β (ho.isTransitive _ hγ hβ)]
  have hηβ : η ∉ β := fun h ↦ ZFSet.mem_irrefl _ (hβη h)
  have hdz : dom z ⊆ β := (cond_spec hβ hz).2.2.1
  have hzd := Book.domain_mono hα hβ hβα hz
  have hG' : IsStem n (glue k s G) := hs.glue hG hc
  have hc' : Cut (glue k s G) k := hs.cut.mono fun _ _ h ↦ .inl h
  induction m with
  | zero =>
    exact ⟨z, hzd, ⟨_, hnz⟩, .refl hα hzd, fun _ _ _ ↦ rfl, fun h ↦ (hηβ (hdz h)).elim,
      fun _ h ↦ .inl h, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ m ih =>
    obtain ⟨r, hr, ⟨L', hnr⟩, hrz, hrs, hrη, hdr, hrp⟩ := ih (fun v h ↦ hp v (by omega))
      (fun v h ↦ hnp v (by omega)) (fun v h ↦ hηp v (by omega)) (fun v h ↦ hst v (by omega))
      (fun v h v' h' ↦ hcom v (by omega) v' (by omega)) (fun v h ↦ hzp v (by omega))
      fun v h ↦ hGf v (by omega)
    have hm := Nat.lt_succ_self m
    have hp := hp m hm
    have hnp := hnp m hm
    have hzp := hzp m hm
    have hGf := hGf m hm
    have hηp := hηp m hm
    have hst := hst m hm
    have hdp {γ : ZFSet.{u}} (h : γ ∈ dom (p m)) (h' : γ ∈ β) : γ ∈ dom z :=
      dom_of_le hβ hzp (mem_dom_restrict.mpr ⟨h, h'⟩)
    have hcom' {γ : ZFSet.{u}} (h : γ ∈ dom (p m)) (h' : γ ∈ dom r) : γ ∈ β ∨ γ = η :=
      (hdr γ h').elim (fun h' ↦ .inl (hdz h'))
        fun ⟨v, hv, h'⟩ ↦ hcom m hm v (by omega) (by omega) γ h h'
    have hzK {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In N.carrier) {K : Set ZFSet.{u}}
        (hK : IsGeneric (B.poset (B.index_lt hγ)) K) (hrK : restrict r γ ∈ K)
        (hzr : restrict z γ ∈ fsDomain N.carrier γ) : restrict z γ ∈ K :=
      hK.upward hrK hzr ((hrz.restrict hα hr hzd (B.index_lt hγ)).le ht (B.index_lt hγ)
        (hK.subset hrK) hzr)
    -- the continued stems keep the promises with levels below `β`
    have hlast {γ ζ ν : ZFSet.{u}} (hγ : γ ∈ aleph2In N.carrier) (hγβ : γ ∉ β)
        (hx : ZFSet.pair ζ ν ∈ L m) (hζ : ζ ∈ β) {K : Set ZFSet.{u}}
        (hK : IsGeneric (B.poset (B.index_lt hγ)) K) (hrK : restrict r γ ∈ K) :
        Follows k (glue k s G) (tow D K ζ) (ev K ν) := by
      have hs' := subset_of_notMem hβ (B.index_lt hγ) hγβ
      have hzK := hzK hγ hK hrK (by
        rw [restrict_of_mem hβ hz hs']; exact Book.domain_mono (B.index_lt hγ) hβ hs' hz)
      rw [restrict_of_mem hβ hz hs'] at hzK
      exact ((follows_res ok (B.index_lt hγ) hK hβ hs' hβc hnp.mem hx hζ).mp (hGf ζ ν hx hζ _
        (Book.res_generic (B.index_lt hγ) hβ hs' hK) ⟨hzK, hz⟩)).glue hs hc
    obtain ⟨t, htd, hnt, hdt, htp, htr, hts, hts', -⟩ := merge ok ht hα hg' hp hr hnp hnr hG' hc'
      (fun γ hγ hγr hT i j h ↦ by
        rcases hcom' hγ hγr with hγβ | rfl
        · rw [hrs γ (hdp hγ hγβ) hT]
          exact stem_sub ok ht hβ hgβ hα hβα hz hp hnp hzp hγ hγβ hT i j h
        · exact hrη hγr ▸ .inl (hst ▸ h))
      (fun γ hγ hγr hT ζ ν hx hζ hζr hγ2 K hK hrK ↦ by
        rcases hcom' hγ hγr with hγβ | rfl
        · rw [hrs γ (hdp hγ hγβ) hT]
          exact ext_of_le' ok ht hβ hgβ hα hβα hz hp hnp hzp hγ hγβ hT hγ2 hK (hzK hγ2 hK hrK
            (Book.restrict_mem_domain hβ (B.index_lt hγ2) (B.subset_of_mem hβ hγβ) hz)) hx hζ
        · rw [hrη hγr]
          refine hlast hγ2 hηβ hx ((hcom' (hnp.level ζ ν hx) hζr).resolve_right ?_) hK hrK
          rintro rfl
          exact ZFSet.mem_irrefl _ hζ)
      (fun γ hγ hγr hT ζ ν hx hζ hζr i hi j h ↦ by
        rcases hcom' hγ hγr with hγβ | rfl
        · exact (hζr (hrz.dom (hdp (hnp.level ζ ν hx)
            ((B.index_ordinal hβ).isTransitive _ hγβ hζ)))).elim
        · exact hrη hγr ▸ h)
      (fun γ hγ hγr hT ζ ν hx hζ hζr hγ2 K hK hrK ↦ by
        have hγβ : γ ∉ β := fun h ↦ hγr (hrz.dom (hdp hγ h))
        rcases hcom' (hnp.level ζ ν hx) hζr with h | rfl
        · exact hlast hγ2 hγβ hx h hK hrK
        rcases ZFSet.mem_insert_iff.mp ((cond_spec hα hp).2.2.1 hγ) with rfl | h
        · exact (hγr hζr).elim
        · exact (ZFSet.mem_irrefl _ (ho.isTransitive _ h hζ)).elim)
      (fun γ hγ hγr hT hγ2 K hK hrK ↦ by
        rcases hcom' hγ hγr with hγβ | rfl
        · have hzK := hzK hγ2 hK hrK
            (Book.restrict_mem_domain hβ (B.index_lt hγ2) (B.subset_of_mem hβ hγβ) hz)
          have ha := ((cond_spec hα hr).2.2.2 γ hγr).1
          exact (hrz.rel γ (hdp hγ hγβ) hγ2 K hK hrK).trans ok hK ha
            (rel_free ht hβ hgβ hα hp hzp hγ hγβ hγ2 hK hzK)
        · exact (hT hηT).elim)
    refine ⟨t, htd, ⟨_, hnt⟩, htr.trans ok ht hα htd hr hrz,
      fun γ hγ hT ↦ (hts γ (hrz.dom hγ) hT).trans (hrs γ hγ hT), fun _ ↦ ?_, fun γ hγ ↦ ?_,
      fun v hv ↦ ?_⟩
    · by_cases hηr : η ∈ dom r
      · exact (hts η hηr hηT).trans (hrη hηr)
      · rw [hts' η hηp hηr hηT, hst]
        funext i j
        simp only [glue, eq_iff_iff]
        tauto
    · rcases (hdt γ).mp hγ with h | h
      · exact .inr ⟨m, hm, h⟩
      · exact (hdr γ h).imp_right fun ⟨v, hv, h⟩ ↦ ⟨v, by omega, h⟩
    · rcases Nat.lt_succ_iff_lt_or_eq.mp hv with hv | rfl
      exacts [htr.trans ok ht hα htd hr (hrp v hv), htp]

end TopologyByExample.Forcing.MixedTower
