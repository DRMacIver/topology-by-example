/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Decide
public import TopologyByExample.Forcing.FilterMiller.Windows

/-!
# Extending all short nodes of a condition with a big family

Let a condition of the forcing with big families and a bound `m` be given. There is an extension
which has the same stem and the same nodes below `m`, and whose parts above all other nodes lie in
a given dense open class.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q : Pre} {o s t u : Finset ℕ} {m : ℕ}

/-- The set `s` is the part of `u` below `m`. -/
private def Over (m : ℕ) (s u : Finset ℕ) : Prop :=
  (∀ a ∈ s, a < m) ∧ s ⊆ u ∧ ∀ a ∈ u, a ∉ s → m ≤ a

private theorem Over.ext (h : Over m s u) : Ext s u :=
  ⟨h.2.1, fun b hb hbs a ha ↦ (h.1 a ha).trans_le (h.2.2 b hb hbs)⟩

private theorem Over.refl (h : ∀ a ∈ s, a < m) : Over m s s :=
  ⟨h, subset_rfl, fun _ h h' ↦ absurd h h'⟩

private theorem Over.union (h : Over m s u) {x : Finset ℕ} (hx : ∀ a ∈ x, m ≤ a) :
    Over m s (u ∪ x) := by
  refine ⟨h.1, h.2.1.trans Finset.subset_union_left, fun a ha has ↦ ?_⟩
  rcases Finset.mem_union.mp ha with ha | ha
  exacts [h.2.2 a ha has, hx a ha]

private theorem Over.unique (h : Over m s u) (h' : Over m t u) : s = t := by
  ext a
  constructor <;> intro ha <;> by_contra hn
  · exact absurd (h.1 a ha) (h'.2.2 a (h.2.1 ha) hn).not_gt
  · exact absurd (h'.1 a ha) (h.2.2 a (h'.2.1 ha) hn).not_gt

/-- A condition all of whose nodes extend nodes below `m` by elements above `m`. -/
private structure Cut (V : Set ZFSet.{u}) (m : ℕ) (o : Finset ℕ) (p q : Pre) : Prop where
  real : RealP V q
  cond : Cond q o
  le : Below' q p
  keep : ∀ s ∈ p.S, (∀ a ∈ s, a < m) → s ∈ q.S
  over : ∀ u ∈ q.S, ∃ s ∈ q.S, Over m s u
  tail : ∀ z ∈ q.Z, ∀ a ∈ z, m ≤ a

private theorem exists_cut (hp : RealP V p) (hpo : Cond p o) (ho : ∀ a ∈ o, a < m) :
    ∃ q, Cut V m o p q := by
  have := hp.Z
  have := hp.S
  refine ⟨⟨{z | z ∈ p.Z ∧ ∀ a ∈ z, m ≤ a}, {u | u ∈ p.S ∧ ∃ s ∈ p.S, Over m s u}⟩, ?_, ?_,
    ⟨.of_subset fun _ h ↦ h.1, fun _ h ↦ h.1⟩, fun s hs h ↦ ⟨hs, s, hs, .refl h⟩,
    fun u ⟨_, s, hs, h⟩ ↦ ⟨s, ⟨hs, s, hs, .refl h.1⟩, h⟩, fun _ h ↦ h.2⟩
  · refine PTerm.real (P := fun _ ↦ _) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold Over
    pdef
  · refine ⟨hpo.big.tail m, ⟨hpo.stem, o, hpo.stem, .refl ho⟩, fun s hs ↦ hpo.ext s hs.1, ?_⟩
    rintro u ⟨hu, s, hs, h⟩ z ⟨hz, hzm⟩ huz
    obtain ⟨x, hx, h0, hS⟩ := hpo.step u hu z hz huz
    exact ⟨x, hx, h0, hS, s, hs, h.union fun a ha ↦ hzm a (hx ha)⟩

variable {D : Pre → Prop}

/-- Treat the nodes over one node `s` below `m`. -/
private theorem Cut.step (h : Cut V m o p q) (hD : DefP V D)
    (hmono : ∀ ⦃p q⦄, D p → Below' q p → D q)
    (hdense : ∀ r s, RealP V r → Cond r s → Below' r p →
      ∃ d t, RealP V d ∧ Cond d t ∧ Below' d r ∧ D d) (hs : s ∈ q.S) (hsm : ∀ a ∈ s, a < m) :
    ∃ r, Cut V m o p r ∧ Below' r q ∧ ∀ u ∈ r.S, Over m s u → u ≠ s → D (above u r) := by
  have := h.real.Z
  have := h.real.S
  let c : Pre := ⟨q.Z, {u | u ∈ q.S ∧ Over m s u}⟩
  have hc : RealP V c := by
    refine PTerm.real (P := fun _ ↦ c) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold c Over
    pdef
  have hcs : Cond c s := ⟨h.cond.big, ⟨hs, .refl hsm⟩, fun u hu ↦ hu.2.ext, fun u hu z hz huz ↦ by
    obtain ⟨x, hx, h0, hS⟩ := h.cond.step u hu.1 z hz huz
    exact ⟨x, hx, h0, hS, hu.2.union fun a ha ↦ h.tail z hz a (hx ha)⟩⟩
  have hcq : Below' c q := ⟨.refl _, fun _ h ↦ h.1⟩
  have hD' : DefNP V (fun _ d ↦ D d) := (hD.reindex fun _ ↦ 1).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨d, hd, hds, hdc, hdD⟩ := exists_skeleton (𝒳 := fun _ ↦ True) (.prop' _) hD' hD'
    (fun _ _ _ _ ↦ trivial) (fun _ _ _ _ _ _ _ _ ↦ trivial) (fun _ _ _ _ _ h ↦ h)
    (fun _ d t _ hd _ ↦ hmono hd (above_le t d)) hc trivial hcs fun r t _ hr hrt hrc ↦ by
      obtain ⟨d, t, h1, h2, h3, h4⟩ := hdense r t hr hrt (hrc.trans (hcq.trans h.le))
      exact ⟨d, t, h1, h4, h2, h3⟩
  have := hd.Z
  have := hd.S
  let r : Pre := ⟨d.Z, {u | (u ∈ q.S ∧ ¬ Over m s u) ∨ u ∈ d.S}⟩
  have hrq : Below' r q := ⟨hdc.refine, fun u hu ↦ hu.elim (·.1) fun hu ↦ (hdc.sub hu).1⟩
  have hkeep {t : Finset ℕ} (ht : t ∈ q.S) (htm : ∀ a ∈ t, a < m) : t ∈ r.S := by
    by_cases hts : Over m s t
    · exact .inr (hts.unique (.refl htm) ▸ hds.stem)
    · exact .inl ⟨ht, hts⟩
  have htail : ∀ z ∈ d.Z, ∃ y ∈ q.Z, y ⊆ z := hdc.refine
  -- The members of the new family may be enlarged, so we cut them again.
  let r' : Pre := ⟨{z | z ∈ d.Z ∧ ∀ a ∈ z, m ≤ a}, r.S⟩
  have hr'r : Below' r' r := ⟨.of_subset fun _ h ↦ h.1, subset_rfl⟩
  refine ⟨r', ⟨?_, ⟨hds.big.tail m, hkeep h.cond.stem fun a ha ↦ ?_, fun u hu ↦
    h.cond.ext u (hrq.sub hu), ?_⟩, hr'r.trans (hrq.trans h.le), fun t ht htm ↦
      hkeep (h.keep t ht htm) htm, fun u hu ↦ ?_, fun _ h ↦ h.2⟩, hr'r.trans hrq, ?_⟩
  · refine PTerm.real (P := fun _ ↦ r') (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold r' r Over
    pdef
  · obtain ⟨t, -, ht⟩ := h.over o h.cond.stem
    obtain ⟨t', ht', h1⟩ := h.over s hs
    obtain rfl := h1.unique (.refl hsm)
    by_contra ham
    exact absurd ((h.cond.ext t' hs).1 ha) fun h2 ↦ ham (hsm a h2)
  · rintro u hu z ⟨hz, hzm⟩ huz
    rcases hu with ⟨hu, hus⟩ | hu
    · obtain ⟨y, hy, hyz⟩ := htail z hz
      obtain ⟨x, hx, h0, hS⟩ := h.cond.step u hu y hy (huz.mono hyz)
      refine ⟨x, hx.trans hyz, h0, .inl ⟨hS, fun ho ↦ hus ?_⟩⟩
      refine ⟨ho.1, fun a ha ↦ ?_, fun a ha has ↦ ho.2.2 a (Finset.mem_union_left _ ha) has⟩
      exact (Finset.mem_union.mp (ho.2.1 ha)).resolve_right fun hax ↦
        absurd (ho.1 a ha) (h.tail y hy a (hx hax)).not_gt
    · obtain ⟨x, hx, h0, hS⟩ := hds.step u hu z hz huz
      exact ⟨x, hx, h0, .inr hS⟩
  · obtain ⟨t, ht, htu⟩ := h.over u (hrq.sub hu)
    exact ⟨t, hkeep ht htu.1, htu⟩
  · intro u hu hsu hus
    have hud : u ∈ d.S := hu.resolve_left fun h ↦ h.2 hsu
    obtain ⟨e, -, he, -, hle⟩ := hdD u hud hus
    have hr : Below' (above u r') (above u d) := by
      refine ⟨fun z hz ↦ ⟨z, ⟨hz.1.1, hz.2⟩, subset_rfl⟩, fun v hv ↦ ?_⟩
      refine ⟨hv.1.resolve_left fun h ↦ h.2 ⟨hsm, hsu.2.1.trans hv.2.1, fun a ha has ↦ ?_⟩, hv.2⟩
      by_cases hau : a ∈ u
      · exact hsu.2.2 a hau has
      · obtain ⟨b, hb, hbs⟩ : ∃ b ∈ u, b ∉ s := by
          by_contra! hn
          exact hus (Finset.Subset.antisymm hn hsu.2.1)
        exact (hsu.2.2 b hb hbs).trans (hv.2.2 a ha hau b hb).le
    exact hmono he (hr.trans hle)

/-- **Extending all short nodes.** A condition has an extension with the same stem and the same
nodes below `m`, whose parts above all other nodes belong to a given dense open class. -/
theorem exists_extend_short (hp : RealP V p) (hpo : Cond p o) (ho : ∀ a ∈ o, a < m)
    (hD : DefP V D) (hmono : ∀ ⦃p q⦄, D p → Below' q p → D q)
    (hdense : ∀ r s, RealP V r → Cond r s → Below' r p →
      ∃ d t, RealP V d ∧ Cond d t ∧ Below' d r ∧ D d) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ (∀ s ∈ p.S, (∀ a ∈ s, a < m) → s ∈ q.S) ∧
      (∀ z ∈ q.Z, ∀ a ∈ z, m ≤ a) ∧ ∀ u ∈ q.S, (∃ a ∈ u, m ≤ a) → D (above u q) := by
  classical
  have key (F : Finset (Finset ℕ)) (hF : ∀ s ∈ F, s ∈ p.S ∧ ∀ a ∈ s, a < m) :
      ∃ q, Cut V m o p q ∧ ∀ s ∈ F, ∀ u ∈ q.S, Over m s u → u ≠ s → D (above u q) := by
    induction F using Finset.induction_on with
    | empty => exact (exists_cut hp hpo ho).imp fun q h ↦ ⟨h, by simp⟩
    | insert s F _ ih =>
      obtain ⟨q, hq, hqF⟩ := ih fun s hs ↦ hF s (Finset.mem_insert_of_mem hs)
      obtain ⟨hs, hsm⟩ := hF s (Finset.mem_insert_self _ _)
      obtain ⟨r, hr, hrq, hrs⟩ := hq.step hD hmono hdense (hq.keep s hs hsm) hsm
      refine ⟨r, hr, fun t ht u hu htu hut ↦ ?_⟩
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact hrs u hu htu hut
      · exact hmono (hqF t ht u (hrq.sub hu) htu hut) (above_mono hrq u)
  obtain ⟨q, hq, hqF⟩ := key ((Finset.range m).powerset.filter (· ∈ p.S)) fun s hs ↦ by
    simp only [Finset.mem_filter, Finset.mem_powerset] at hs
    exact ⟨hs.2, fun a ha ↦ Finset.mem_range.mp (hs.1 ha)⟩
  refine ⟨q, hq.real, hq.cond, hq.le, hq.keep, hq.tail, fun u hu ⟨a, ha, hma⟩ ↦ ?_⟩
  obtain ⟨s, hs, hsu⟩ := hq.over u hu
  refine hqF s ?_ u hu hsu fun h ↦ absurd (hsu.1 a (h ▸ ha)) hma.not_gt
  simp only [Finset.mem_filter, Finset.mem_powerset]
  exact ⟨fun a ha ↦ Finset.mem_range.mpr (hsu.1 a ha), hq.le.sub hs⟩

/-- The first component of a pair which also codes a number. -/
private def unpack (x : Pre) : Pre := ⟨{s | fs (2 * code s) ∈ x.Z}, x.S⟩

/-- The pair `x` codes the number `m`. -/
private def Num (x : Pre) (m : ℕ) : Prop := fs (2 * m + 1) ∈ x.Z

private def pack (p : Pre) (m : ℕ) : Pre :=
  ⟨{s | (∃ c, code s = 2 * c ∧ fs c ∈ p.Z) ∨ code s = 2 * m + 1}, p.S⟩

private theorem unpack_pack (p : Pre) (m : ℕ) : unpack (pack p m) = p := by
  refine Pre.ext (Set.ext fun s ↦ ?_) rfl
  simp only [unpack, pack, Set.mem_ofPred_eq, code_fs]
  constructor
  · rintro (⟨c, h, hc⟩ | h)
    · obtain rfl : c = code s := by omega
      rwa [fs_code] at hc
    · omega
  · exact fun h ↦ .inl ⟨_, rfl, by rwa [fs_code]⟩

private theorem num_pack {m n : ℕ} : Num (pack p m) n ↔ n = m := by
  simp only [Num, pack, Set.mem_ofPred_eq, code_fs]
  constructor
  · rintro (⟨c, h, -⟩ | h) <;> omega
  · rintro rfl
    exact .inr rfl

/-- Sequences of pairs and numbers can be chosen inside the model. -/
theorem exists_seq_nat {X : Pre → ℕ → Prop}
    (hX : DefinablePred V (fun ρ ↦ X (dp (ρ 1)) (de ℕ (ρ 0))))
    {R : ℕ → Pre → ℕ → Pre → ℕ → Prop} (hR : DefinablePred V (fun ρ ↦
      R (de ℕ (ρ 4)) (dp (ρ 3)) (de ℕ (ρ 1)) (dp (ρ 2)) (de ℕ (ρ 0))))
    {a : Pre} {b : ℕ} (ha : RealP V a) (hab : X a b) (htot : ∀ k p m, RealP V p → X p m →
      ∃ q n, RealP V q ∧ X q n ∧ R k p m q n) :
    ∃ (P : ℕ → Pre) (n : ℕ → ℕ), P 0 = a ∧ n 0 = b ∧ (∀ k, X (P k) (n k)) ∧
      (∀ k, R k (P k) (n k) (P (k + 1)) (n (k + 1))) ∧ PTerm V (fun ρ ↦ P (de ℕ (ρ 0))) ∧
        Term V (fun ρ ↦ n (de ℕ (ρ 0))) := by
  have hpack {p : Pre} (hp : RealP V p) (m : ℕ) : RealP V (pack p m) := by
    have := hp.Z
    have := hp.S
    refine PTerm.real (P := fun _ ↦ pack p m) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold pack
    pdef
  let Y (x : Pre) : Prop := ∃ p, RealP V p ∧ ∃ m, x = pack p m ∧ X p m
  have hdpack (i : ℕ) (j : ℕ) : PTerm V (fun ρ ↦ pack (dp (ρ i)) (de ℕ (ρ j))) := by
    unfold pack
    pdef
  have hY : DefP V Y := by
    unfold DefP Y
    pdef [hX, hdpack]
  let R' (k : ℕ) (x y : Pre) : Prop := ∃ p, RealP V p ∧ ∃ q, RealP V q ∧ ∃ m n, x = pack p m ∧
    y = pack q n ∧ R k p m q n
  have hR' : DefinablePred V (fun ρ ↦ R' (de ℕ (ρ 0)) (dp (ρ 1)) (dp (ρ 2))) := by
    unfold R'
    pdef [hR, hdpack]
  obtain ⟨S, h0, hS, hSR, hSt⟩ := exists_seq hY hR' (hpack ha b) ⟨a, ha, b, rfl, hab⟩
    fun k x _ ⟨p, hp, m, hx, hXp⟩ ↦ by
      obtain ⟨q, n, hq, hXq, h⟩ := htot k p m hp hXp
      exact ⟨pack q n, hpack hq n, ⟨q, hq, n, rfl, hXq⟩, p, hp, q, hq, m, n, hx, rfl, h⟩
  choose P hP n hn hXP using fun k ↦ (hS k).2
  have hPS (k : ℕ) : P k = unpack (S k) := by rw [hn, unpack_pack]
  have hnS (k m : ℕ) : m = n k ↔ Num (S k) m := by rw [hn, num_pack]
  have he {p q : Pre} {m n : ℕ} (h : pack p m = pack q n) : p = q ∧ m = n :=
    ⟨by rw [← unpack_pack p m, h, unpack_pack], num_pack.mp (h ▸ num_pack.mpr rfl)⟩
  refine ⟨P, n, (he ((hn 0).symm.trans h0)).1, (he ((hn 0).symm.trans h0)).2, hXP, fun k ↦ ?_,
    ?_, ?_⟩
  · obtain ⟨p, -, q, -, m, l, h1, h2, h⟩ := hSR k
    obtain ⟨rfl, rfl⟩ := he ((hn k).symm.trans h1)
    obtain ⟨rfl, rfl⟩ := he ((hn (k + 1)).symm.trans h2)
    exact h
  · simp only [hPS]
    unfold unpack
    pdef [PTerm.at hSt]
  · have h : DefinablePred V (fun ρ ↦ Num (S (de ℕ (ρ 1))) (de ℕ (ρ 0))) := by
      unfold Num
      pdef [PTerm.at hSt]
    exact h.of_iff fun ρ _ ↦ (hnS _ _).symm

/-- **Fusion along windows.** Let a decreasing sequence of conditions with one stem and an
increasing sequence of bounds be given. If each condition keeps the nodes of the previous one
below the bound, and its big family handles the colourings of the next window, then there is a `q`
such that each extension of `q` has parts below arbitrarily late members of the sequence. -/
theorem exists_window_fusion {P : ℕ → Pre} {n : ℕ → ℕ} (hP : PTerm V (fun ρ ↦ P (de ℕ (ρ 0))))
    (hnt : Term V (fun ρ ↦ n (de ℕ (ρ 0)))) (hPo : ∀ k, Cond (P k) o) (ho : ∀ a ∈ o, a < n 0)
    (hle : ∀ k, Below' (P (k + 1)) (P k)) (hn : ∀ k, n k < n (k + 1))
    (hkeep : ∀ k, ∀ s ∈ (P k).S, (∀ a ∈ s, a < n k) → s ∈ (P (k + 1)).S)
    (hwin : ∀ k, Window (P (k + 1)).Z k (n k) (n (k + 1))) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q (P 0) ∧ ∀ r s, Cond r s → Below' r q → ∀ j, ∃ l ≥ j,
      ∃ t ∈ r.S, t ∈ (P (l + 1)).S ∧ (∃ a ∈ t, n l ≤ a) ∧ (∀ a ∈ t, a < n (l + 1)) ∧
        Below' (above t r) (above t (P (l + 1))) := by
  have hmono {m k : ℕ} (h : m ≤ k) : Below' (P k) (P m) := by
    induction k, h using Nat.le_induction with
    | base => exact .refl _
    | succ k _ ih => exact (hle k).trans ih
  have hnm : StrictMono n := strictMono_nat_of_lt_succ hn
  have hkeep' {k l : ℕ} (h : k ≤ l) {s : Finset ℕ} (hs : s ∈ (P k).S) (hsk : ∀ a ∈ s, a < n k) :
      s ∈ (P l).S := by
    induction l, h using Nat.le_induction with
    | base => exact hs
    | succ l hl ih => exact hkeep l s ih fun a ha ↦ (hsk a ha).trans_le (hnm.monotone hl)
  let q : Pre := ⟨{z | ∃ j, z ∈ (P (j + 1)).Z ∧ ∀ a ∈ z, n j ≤ a ∧ a < n (j + 1)},
    {s | ∃ j, s ∈ (P j).S ∧ ∀ a ∈ s, a < n j}⟩
  -- A node with an element beyond a bound belongs to the conditions up to that stage.
  have hlate {s : Finset ℕ} (hs : s ∈ q.S) {a l : ℕ} (ha : a ∈ s) (hla : n l ≤ a) :
      s ∈ (P (l + 1)).S := by
    obtain ⟨k, hs, hsk⟩ := hs
    exact (hmono (Nat.succ_le_of_lt (hnm.lt_iff_lt.mp (hla.trans_lt (hsk a ha))))).sub hs
  have hc : Cond q o := by
    refine ⟨big_of_windows fun k m ↦ ?_, ⟨0, (hPo 0).stem, ho⟩, ?_, ?_⟩
    · exact ⟨_, max k m, _, _, le_max_left _ _, (le_max_right k m).trans hnm.le_apply,
        hwin _, fun z hz h ↦ ⟨_, hz, h⟩⟩
    · rintro s ⟨j, hs, -⟩
      exact (hPo j).ext s hs
    · rintro s hs z ⟨j, hz, hzj⟩ hsz
      obtain ⟨a, ha⟩ := (hPo (j + 1)).nonempty z hz
      have hsj (b : ℕ) (hb : b ∈ s) : b < n (j + 1) := (hsz b hb a ha).trans (hzj a ha).2
      have hS : s ∈ (P (j + 1)).S := by
        obtain ⟨k, hs', hsk⟩ := hs
        rcases le_total k (j + 1) with h | h
        · exact hkeep' h hs' hsk
        · exact (hmono h).sub hs'
      obtain ⟨x, hx, h0, hS⟩ := (hPo (j + 1)).step s hS z hz hsz
      refine ⟨x, hx, h0, j + 1, hS, fun b hb ↦ ?_⟩
      rcases Finset.mem_union.mp hb with hb | hb
      exacts [hsj b hb, (hzj b (hx hb)).2]
  refine ⟨q, ?_, hc, ⟨fun z ⟨j, hz, _⟩ ↦ (hmono (Nat.zero_le _)).refine z hz,
    fun s ⟨j, hs, _⟩ ↦ (hmono (Nat.zero_le _)).sub hs⟩, fun r s hr hrq j ↦ ?_⟩
  · refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold q
    pdef [PTerm.at hP, Term.at hnt]
  obtain ⟨t, ht, a, hat, hja, -⟩ := hr.exists_longer (n j)
  -- The window which contains the last element of the node.
  have hne : t.Nonempty := ⟨a, hat⟩
  have hmax := t.max'_mem hne
  have hjm : n j ≤ t.max' hne := hja.trans (t.le_max' a hat)
  let l := Nat.findGreatest (fun i ↦ n i ≤ t.max' hne) (t.max' hne)
  have hl : n l ≤ t.max' hne :=
    Nat.findGreatest_spec (P := fun i ↦ n i ≤ t.max' hne) (hnm.le_apply.trans hjm) hjm
  have hl' : t.max' hne < n (l + 1) := by
    by_contra! h
    exact Nat.findGreatest_is_greatest (P := fun i ↦ n i ≤ t.max' hne) (Nat.lt_succ_self l)
      (hnm.le_apply.trans h) h
  refine ⟨l, Nat.le_findGreatest (hnm.le_apply.trans hjm) hjm, t, ht, hlate (hrq.sub ht) hmax hl,
    ⟨_, hmax, hl⟩, fun b hb ↦ (t.le_max' b hb).trans_lt hl', fun z hz ↦ ?_, fun u hu ↦
      ⟨hlate (hrq.sub hu.1) (hu.2.1 hmax) hl, hu.2⟩⟩
  obtain ⟨y, ⟨i, hy, hyi⟩, hyz⟩ := hrq.refine z hz.1
  obtain ⟨b, hb⟩ := (hPo (i + 1)).nonempty y hy
  have hli : l ≤ i := Nat.lt_succ_iff.mp (hnm.lt_iff_lt.mp
    (hl.trans_lt ((hz.2 _ hmax b (hyz hb)).trans (hyi b hb).2)))
  obtain ⟨w, hw, hwy⟩ := (hmono (Nat.succ_le_succ hli)).refine y hy
  exact ⟨w, ⟨hw, hz.2.mono (hwy.trans hyz)⟩, hwy.trans hyz⟩

end TopologyByExample.Forcing.FilterMiller
