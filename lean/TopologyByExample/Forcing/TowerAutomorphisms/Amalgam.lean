/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Merge

/-!
# Amalgamation of normal conditions with the same last stem

Let `p` and `p'` be normal conditions of the same height with the same stem at their last coordinate
`η`, and let `β` be an earlier stage which contains all other coordinates common to both supports.
If their restrictions to `β` have a common stronger normal condition `z`, and some stem keeps their
promises of levels below `β`, then `p` and `p'` have a common stronger condition. It is obtained by
merging `z` first with `p'` and then with `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K : Set ZFSet.{u}}
  {α β γ η ζ ν p p' r z L L' Lz : ZFSet.{u}} {n k : ℕ}

theorem restrict_restrict {p : ZFSet.{u}} (h : β ⊆ γ) :
    restrict (restrict p γ) β = restrict p β := by
  ext x
  simp only [mem_restrict]
  exact ⟨fun ⟨⟨h1, _⟩, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, y, hy, h2⟩ ↦ ⟨⟨h1, y, h hy, h2⟩, y, hy, h2⟩⟩

/-- A condition of a stage is its own restriction. -/
theorem restrict_of_mem (hβ : B.Index β) (hp : p ∈ fsDomain N.carrier β) (h : β ⊆ γ) :
    restrict p γ = p := by
  ext x
  refine mem_restrict.trans ⟨And.left, fun hx ↦ ⟨hx, ?_⟩⟩
  obtain ⟨y, y', rfl⟩ := (cond_spec hβ hp).1.1 x hx
  exact ⟨y, h ((cond_spec hβ hp).2.2.1 (mem_dom.mpr ⟨y', hx⟩)), y', rfl⟩

/-- The order at each coordinate passes to restrictions. -/
theorem Below.restrict (h : Below D B r p) (hα : B.Index α) (hr : r ∈ fsDomain N.carrier α)
    (hp : p ∈ fsDomain N.carrier α) (hγ : B.Index γ) :
    Below D B (Forcing.restrict r γ) (Forcing.restrict p γ) := by
  refine ⟨fun x hx ↦ ?_, fun x hx hx2 K hK hrK ↦ ?_⟩ <;> obtain ⟨h1, h2⟩ := mem_dom_restrict.mp hx
  · exact mem_dom_restrict.mpr ⟨h.dom h1, h2⟩
  · rw [restrict_restrict ((B.index_ordinal hγ).isTransitive _ h2)] at hrK
    rw [apply_restrict (cond_spec hα hr).1 (h.dom h1) h2, apply_restrict (cond_spec hα hp).1 h1 h2]
    exact h.rel x h1 hx2 K hK hrK

/-- Restrictions of generic filters agree with them, in terms of following. -/
theorem follows_res (ok : D.Ok N.carrier) (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hγ : B.Index γ) (hs : γ ⊆ α) (hL : L ∈ D.X) (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ γ)
    {f : ℕ → ℕ → Prop} : Follows k f (tow D (B.res K γ) ζ) (ev (B.res K γ) ν) ↔
      Follows k f (tow D K ζ) (ev K ν) := by
  have h := agree_res hα ok hK hγ hs
  rw [h.tow ζ hζ, h.ev L hL ζ hζ ν hx]

section

variable (ok : D.Ok N.carrier) (ht : IsTower D B) (hβ : B.Index β)
  (hgβ : ∀ γ ∈ β, B.Good γ) (hα : B.Index α) (hβα : β ⊆ α)

include ok ht hgβ hα hβα

/-- A condition below the restriction of a normal condition extends its stems and keeps its
promises. -/
theorem ext_of_le (hp : p ∈ fsDomain N.carrier α) (hnp : NormalAt D k L p)
    (hzp : (B.poset hβ).Le z (restrict p β)) (hγ : γ ∈ dom p) (hγβ : γ ∈ β)
    (hK : IsGeneric (B.poset hβ) K) (hzK : z ∈ K) :
    (∀ i j, D.st γ (apply p γ) i j → D.st γ (apply z γ) i j) ∧
      ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ γ →
        Follows k (D.st γ (apply z γ)) (tow D K ζ) (ev K ν) := by
  have hpr := Book.restrict_mem_domain hα hβ hβα hp
  have hpK : restrict p β ∈ K := hK.upward hzK hpr hzp
  have hd : γ ∈ dom (restrict p β) := mem_dom_restrict.mpr ⟨hγ, hγβ⟩
  have hn := normal_restrict hα ok hnp hp hβ
  have hr := rel_of_le hβ ok ht hK hgβ hzp hzK hd
  have ha : apply (restrict p β) γ = apply p γ := apply_restrict (cond_spec hα hp).1 hγ hγβ
  obtain ⟨⟨k', hk', h1, -, h3⟩, -⟩ := hr (hn.act ok ht hβ hgβ hK hpK hd)
  rw [ha] at hk' h1 h3
  obtain rfl := (hnp.stem γ hγ).unique hk'
  refine ⟨h1, fun ζ ν hx hζ ↦ h3 ζ ν ?_⟩
  rw [hnp.prom γ hγ]
  exact pair_mem_low.mpr ⟨hx, hζ⟩

/-- The same for generic filters of an earlier stage. -/
private theorem ext_of_le' (hz : z ∈ fsDomain N.carrier β) (hp : p ∈ fsDomain N.carrier α)
    (hnp : NormalAt D k L p) (hzp : (B.poset hβ).Le z (restrict p β)) (hγ : γ ∈ dom p)
    (hγβ : γ ∈ β) (hγ2 : γ ∈ aleph2In N.carrier) (hK : IsGeneric (B.poset (B.index_lt hγ2)) K)
    (hzK : restrict z γ ∈ K) (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ γ) :
    Follows k (D.st γ (apply z γ)) (tow D K ζ) (ev K ν) := by
  have hs := B.subset_of_mem hβ hγβ
  obtain ⟨K', hK', hzK', rfl⟩ := Book.exists_extend hβ (B.index_lt hγ2) hs hK hz hzK
  exact (follows_res ok hβ hK' (B.index_lt hγ2) hs hnp.mem hx hζ).mpr
    ((ext_of_le ok ht hβ hgβ hα hβα hp hnp hzp hγ hγβ hK' hzK').2 ζ ν hx hζ)

/-- The stems of a condition below the restriction of a normal condition extend its stems. -/
theorem stem_sub (hz : z ∈ fsDomain N.carrier β) (hp : p ∈ fsDomain N.carrier α)
    (hnp : NormalAt D k L p) (hzp : (B.poset hβ).Le z (restrict p β)) (hγ : γ ∈ dom p)
    (hγβ : γ ∈ β) (i j : ℕ) (h : D.st γ (apply p γ) i j) : D.st γ (apply z γ) i j := by
  obtain ⟨K, hK, hzK⟩ := exists_generic N (B.poset hβ) hz
  exact (ext_of_le ok ht hβ hgβ hα hβα hp hnp hzp hγ hγβ hK hzK).1 i j h

omit ok ht hgβ hα hβα in
private theorem subset_of_notMem (hβ : B.Index β) (hγ : B.Index γ) (h : γ ∉ β) : β ⊆ γ := by
  rcases (B.index_ordinal hβ).mem_trichotomous (B.index_ordinal hγ) with h' | rfl | h'
  · exact (B.index_ordinal hγ).isTransitive _ h'
  · exact fun _ h ↦ h
  · exact (h h').elim

/-- Merging a normal condition `z` of the stage `β` with a condition `p` whose restriction to `β`
is weaker. Above `β` the stems of `p` are continued by `G`. -/
theorem raise (hg : ∀ γ ∈ α, ∀ β ∈ γ, B.Good β) (hz : z ∈ fsDomain N.carrier β)
    (hnz : NormalAt D n Lz z) (hp : p ∈ fsDomain N.carrier α) (hnp : NormalAt D k L p)
    (hzp : (B.poset hβ).Le z (restrict p β)) {G : ℕ → ℕ → Prop} (hG : IsStem n G) (hc : Cut G k)
    (hGf : ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ζ ∈ β → ∀ K, IsGeneric (B.poset hβ) K → z ∈ K →
      Follows k G (tow D K ζ) (ev K ν)) :
    ∃ r ∈ fsDomain N.carrier α, NormalAt D n (L ∪ Lz) r ∧
      (∀ γ, γ ∈ dom r ↔ γ ∈ dom p ∨ γ ∈ dom z) ∧ Below D B r p ∧ Below D B r z ∧
      (∀ γ ∈ dom z, D.st γ (apply r γ) = D.st γ (apply z γ)) ∧
      ∀ γ ∈ dom p, γ ∉ dom z → D.st γ (apply r γ) = glue k (D.st γ (apply p γ)) G := by
  have hdz : dom z ⊆ β := (cond_spec hβ hz).2.2.1
  have hdp {γ : ZFSet.{u}} (h : γ ∈ dom p) (h' : γ ∈ β) : γ ∈ dom z :=
    dom_of_le hβ hzp (mem_dom_restrict.mpr ⟨h, h'⟩)
  refine merge ok ht hα hg hp (Book.domain_mono hα hβ hβα hz) hnp hnz hG hc
    (fun γ hγ hγz ↦ stem_sub ok ht hβ hgβ hα hβα hz hp hnp hzp hγ (hdz hγz))
    (fun γ hγ hγz ζ ν hx hζ _ hγ2 K hK hzK ↦
      ext_of_le' ok ht hβ hgβ hα hβα hz hp hnp hzp hγ (hdz hγz) hγ2 hK hzK hx hζ)
    (fun γ hγ hγz ζ ν hx hζ hζz ↦ (hζz (hdp (hnp.level ζ ν hx)
      ((B.index_ordinal hβ).isTransitive _ (hdz hγz) hζ))).elim) ?_
  intro γ hγ hγz ζ ν hx hζ hζz hγ2 K hK hzK
  have hs := subset_of_notMem hβ (B.index_lt hγ2) fun h ↦ hγz (hdp hγ h)
  rw [restrict_of_mem hβ hz hs] at hzK
  exact (follows_res ok (B.index_lt hγ2) hK hβ hs hnp.mem hx (hdz hζz)).mp
    (hGf ζ ν hx (hdz hζz) _ (Book.res_generic (B.index_lt hγ2) hβ hs hK) ⟨hzK, hz⟩)

end

/-- Amalgamation of two normal conditions with the same height and the same last stem. -/
theorem amalgam (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
    (hg : ∀ γ ∈ η, B.Good γ) (hβ : B.Index β) (hβη : β ⊆ η) (hz : z ∈ fsDomain N.carrier β)
    (hnz : NormalAt D n Lz z)
    (hp : p ∈ fsDomain N.carrier (insert η η)) (hp' : p' ∈ fsDomain N.carrier (insert η η))
    (hnp : NormalAt D k L p) (hnp' : NormalAt D k L' p') (hηp : η ∈ dom p) (hηp' : η ∈ dom p')
    (hst : D.st η (apply p η) = D.st η (apply p' η))
    (hcom : ∀ γ ∈ dom p, γ ∈ dom p' → γ ∈ β ∨ γ = η)
    (hzp : (B.poset hβ).Le z (restrict p β)) (hzp' : (B.poset hβ).Le z (restrict p' β))
    {G : ℕ → ℕ → Prop} (hG : IsStem n G) (hc : Cut G k)
    (hGf : ∀ ζ ν, ZFSet.pair ζ ν ∈ L ∨ ZFSet.pair ζ ν ∈ L' → ζ ∈ β →
      ∀ K, IsGeneric (B.poset hβ) K → z ∈ K → Follows k G (tow D K ζ) (ev K ν)) :
    ∃ t ∈ fsDomain N.carrier η, (B.poset (B.index_lt hη)).Le t (restrict p η) ∧
      (B.poset (B.index_lt hη)).Le t (restrict p' η) ∧ ∃ c ∈ aleph1In N.carrier,
        ∀ K, IsGeneric (B.poset (B.index_lt hη)) K → t ∈ K →
          Rel D K η c (apply p η) ∧ Rel D K η c (apply p' η) := by
  have hα := B.index_succ hη
  have hi := B.index_lt hη
  have hηα : η ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβα : β ⊆ insert η η := fun _ h ↦ hηα (hβη h)
  have ho := B.index_ordinal hi
  have hgβ : ∀ γ ∈ β, B.Good γ := fun γ hγ ↦ hg γ (hβη hγ)
  have hg' : ∀ γ ∈ insert η η, ∀ β ∈ γ, B.Good β := fun γ hγ β hβ ↦ by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    exacts [hg β hβ, hg β (ho.isTransitive _ hγ hβ)]
  have hηβ : η ∉ β := fun h ↦ ZFSet.mem_irrefl _ (hβη h)
  have hdz : dom z ⊆ β := (cond_spec hβ hz).2.2.1
  have hzd := Book.domain_mono hα hβ hβα hz
  have hdp {γ : ZFSet.{u}} (h : γ ∈ dom p) (h' : γ ∈ β) : γ ∈ dom z :=
    dom_of_le hβ hzp (mem_dom_restrict.mpr ⟨h, h'⟩)
  obtain ⟨r, hr, hnr, hdr, hrp, hrz, hrs, hrs'⟩ := raise ok ht hβ hgβ hα hβα hg' hz hnz hp' hnp'
    hzp' hG hc fun ζ ν hx ↦ hGf ζ ν (.inr hx)
  have hηr : η ∈ dom r := (hdr η).mpr (.inl hηp')
  have hrη : D.st η (apply r η) = glue k (D.st η (apply p η)) G := by
    rw [hrs' η hηp' fun h ↦ hηβ (hdz h), hst]
  have hcom' {γ : ZFSet.{u}} (h : γ ∈ dom p) (h' : γ ∈ dom r) : γ ∈ β ∨ γ = η :=
    ((hdr γ).mp h').elim (hcom γ h) fun h' ↦ .inl (hdz h')
  -- the last stem of `r` keeps the promises of `p` with levels below `β`
  have hlast {γ ζ ν : ZFSet.{u}} (hγ : γ ∈ aleph2In N.carrier) (hγβ : γ ∉ β)
      (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ β) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hγ)) K) (hrK : restrict r γ ∈ K) :
      Follows k (D.st η (apply r η)) (tow D K ζ) (ev K ν) := by
    have hs := subset_of_notMem hβ (B.index_lt hγ) hγβ
    have hzK : z ∈ K := by
      have h := ((hrz.restrict hα hr hzd (B.index_lt hγ)).le ht (B.index_lt hγ) (hK.subset hrK)
        (by rw [restrict_of_mem hβ hz hs]; exact Book.domain_mono (B.index_lt hγ) hβ hs hz))
      rw [restrict_of_mem hβ hz hs] at h
      exact hK.upward hrK (Book.domain_mono (B.index_lt hγ) hβ hs hz) h
    rw [hrη]
    exact ((follows_res ok (B.index_lt hγ) hK hβ hs hnp.mem hx hζ).mp (hGf ζ ν (.inl hx) hζ _
      (Book.res_generic (B.index_lt hγ) hβ hs hK) ⟨hzK, hz⟩)).glue (hnp.stem η hηp) hc
  obtain ⟨t, htd, hnt, hdt, htp, htr, -, -⟩ := merge ok ht hα hg' hp hr hnp hnr
    (G := D.st η (apply r η)) (hnr.stem η hηr)
    (hrη ▸ (hnp.stem η hηp).cut.mono fun _ _ h ↦ .inl h)
    (fun γ hγ hγr i j h ↦ by
      rcases hcom' hγ hγr with hγβ | rfl
      · rw [hrs γ (hdp hγ hγβ)]
        exact stem_sub ok ht hβ hgβ hα hβα hz hp hnp hzp hγ hγβ i j h
      · exact hrη ▸ .inl h)
    (fun γ hγ hγr ζ ν hx hζ hζr hγ2 K hK hrK ↦ by
      rcases hcom' hγ hγr with hγβ | rfl
      · rw [hrs γ (hdp hγ hγβ)]
        refine ext_of_le' ok ht hβ hgβ hα hβα hz hp hnp hzp hγ hγβ hγ2 hK ?_ hx hζ
        have hzr := Book.restrict_mem_domain hβ (B.index_lt hγ2) (B.subset_of_mem hβ hγβ) hz
        exact hK.upward hrK hzr ((hrz.restrict hα hr hzd (B.index_lt hγ2)).le ht (B.index_lt hγ2)
          (hK.subset hrK) hzr)
      · refine hlast hγ2 hηβ hx ((hcom' (hnp.level ζ ν hx) hζr).resolve_right ?_) hK hrK
        rintro rfl
        exact ZFSet.mem_irrefl _ hζ)
    (fun γ hγ hγr ζ ν hx hζ hζr i hi j h ↦ by
      rcases hcom' hγ hγr with hγβ | rfl
      · exact (hζr ((hdr ζ).mpr (.inr (hdp (hnp.level ζ ν hx)
          ((B.index_ordinal hβ).isTransitive _ hγβ hζ))))).elim
      · exact h)
    (fun γ hγ hγr ζ ν hx hζ hζr hγ2 K hK hrK ↦ by
      have hγβ : γ ∉ β := fun h ↦ hγr ((hdr γ).mpr (.inr (hdp hγ h)))
      refine hlast hγ2 hγβ hx ((hcom' (hnp.level ζ ν hx) hζr).resolve_right ?_) hK hrK
      rintro rfl
      rcases ZFSet.mem_insert_iff.mp ((cond_spec hα hp).2.2.1 hγ) with rfl | h
      · exact hγr hηr
      · exact ZFSet.mem_irrefl _ (ho.isTransitive _ h hζ))
  have hd {x : ZFSet.{u}} (hx : x ∈ fsDomain N.carrier (insert η η)) :=
    Book.restrict_mem_domain hα hi hηα hx
  have hle := (htr.restrict hα htd hr hi).le ht hi (hd htd) (hd hr)
  have hle' := (hrp.restrict hα hr hp' hi).le ht hi (hd hr) (hd hp')
  have hηt := (hdt η).mpr (.inl hηp)
  refine ⟨restrict t η, hd htd, (htp.restrict hα htd hp hi).le ht hi (hd htd) (hd hp),
    (B.poset hi).le_trans hle hle', apply t η, ((cond_spec hα htd).2.2.2 η hηt).1,
    fun K hK htK ↦ ⟨htp.rel η hηp hη K hK htK, ?_⟩⟩
  exact (htr.rel η hηr hη K hK htK).trans (hnt.stem η hηt)
    (hrp.rel η hηp' hη K hK (hK.upward htK (hd hr) hle))

end TopologyByExample.Forcing.Tower
