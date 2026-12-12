/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DominatingScale

/-!
# A second-countable non-sober Scott dcpo from a dominating scale

Following the stage strategy of Yuxu Chen's *A non-sober core-compact
meet-continuous dcpo*, we use a dominating scale to choose a sub-dcpo
of the reverse pointwise order on Baire space. The Scott topology is generated
by upper bounds on individual coordinates. Here the coordinates are unbounded,
so the topology is not core-compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Filter Set Topology TopologicalSpace
open scoped Ordinal

namespace TopologyByExample

namespace ScaleDcpo

open CardinalCharacteristics

private abbrev I := DominatingIndex
private abbrev Word := Σ n : ℕ, Fin n → ℕ
private abbrev Task := Word ⊕ (I × ℕ)


private def schedule : I ≃ Task × I := by
  have h := aleph0_lt_dominatingNumber.le
  have hi : #I = dominatingNumber := cardinal_dominatingIndex
  refine Classical.choice (Cardinal.eq.mp ?_)
  simp only [Task, mk_prod, mk_sum, lift_id, hi, mk_nat, Cardinal.mul_eq_left h h aleph0_ne_zero,
    Cardinal.add_eq_right h (mk_le_aleph0.trans h), Cardinal.mul_eq_self h]

private def targets (a : I) := exists_indexed_dominating.choose (schedule a).2

private def f (a : I) := DominatingScale.family targets a

private def step (p g : ℕ → ℕ) (n k : ℕ) : ℕ :=
  if k < n then p k else max (p k) (g k)

open Classical in
private def build (a : I) (old : ∀ b : I, b < a → ℕ → ℕ → ℕ) : ℕ → ℕ → ℕ :=
  match (schedule a).1 with
  | .inl w => fun _ k ↦ if h : k < w.1 then w.2 ⟨k, h⟩ else f a k
  | .inr (b, m) =>
    if h : b < a then
      if old b h m ≤ᶠ[atTop] f a then step (old b h m) (f a) else fun _ ↦ f a
    else fun _ ↦ f a

private def pt : I → ℕ → ℕ → ℕ := wellFounded_lt.fix build

private theorem pt_eq (a : I) : pt a = build a (fun b _ ↦ pt b) := by
  rw [pt, WellFounded.fix_eq]

private theorem tail (a : I) (n : ℕ) : pt a n =ᶠ[atTop] f a := by
  have he := pt_eq a
  unfold build at he
  split at he
  · rename_i w _
    rw [he]
    filter_upwards [eventually_ge_atTop w.1] with k hk
    simp [hk.not_gt]
  · split at he
    · split at he
      · rename_i h
        rw [he]
        filter_upwards [eventually_ge_atTop n, h] with k hk hl
        simp [step, hk.not_gt, max_eq_right hl]
      · rw [he]
    · rw [he]

private theorem rank {a b : I} {m n : ℕ} (h : pt a m ≤ pt b n) : a ≤ b := by
  by_contra! hba
  apply DominatingScale.not_eventually_le_family targets hba
  filter_upwards [tail a m, tail b n] with k ha hb
  change f a k ≤ f b k
  rw [← ha, ← hb]
  exact h k

private theorem shape (a : I) :
    (∀ n, pt a n = pt a 0) ∨ ∃ b m, pt a = step (pt b m) (f a) := by
  have he := pt_eq a
  unfold build at he
  split at he
  · left; intro n; rw [he]
  · split at he
    · split at he
      · exact Or.inr ⟨_, _, he⟩
      · left; intro n; rw [he]
    · left; intro n; rw [he]

private theorem extend (w : Word) : ∃ a, ∀ k (hk : k < w.1), pt a 0 k = w.2 ⟨k, hk⟩ := by
  obtain ⟨_, ⟨j, rfl⟩, _⟩ := exists_indexed_dominating.choose_spec 0
  obtain ⟨a, ha⟩ := schedule.surjective (.inl w, j)
  refine ⟨a, fun k hk ↦ ?_⟩
  rw [pt_eq a]
  simp [build, ha, hk]

private theorem approximate (b : I) (m : ℕ) (g : ℕ → ℕ) :
    ∃ a, pt a = step (pt b m) (f a) ∧ g ≤ᶠ[atTop] f a := by
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := exists_indexed_dominating.choose_spec
    (fun k ↦ max (f b k + 1) (g k))
  obtain ⟨a, ha⟩ := schedule.surjective (.inr (b, m), j)
  have he : ∀ᶠ k in atTop, f b k < f a k ∧ g k ≤ f a k := by
    filter_upwards [hj] with k hk
    have hl : exists_indexed_dominating.choose j k ≤ f a k := by
      simpa [targets, ha, f] using DominatingScale.le_family targets a k
    exact max_le_iff.mp (hk.trans hl)
  have hab : b < a := by
    rcases lt_trichotomy b a with h|h|h
    · exact h
    · obtain ⟨k, hk, _⟩ := he.exists
      exact False.elim (hk.ne (by rw [h]))
    · exact False.elim (DominatingScale.not_eventually_le_family targets h
        (he.mono fun _ hk ↦ hk.1.le))
  have hp : pt b m ≤ᶠ[atTop] f a := by
    filter_upwards [he, tail b m] with k hk heq
    exact heq.le.trans hk.1.le
  refine ⟨a, ?_, he.mono fun _ hk ↦ hk.2⟩
  rw [pt_eq a]
  simp [build, ha, hab, hp]

end ScaleDcpo

open ScaleDcpo in
/-- A function from one stage of the scale construction. -/
structure ScaleDcpo where
  /-- Values on the natural numbers, with smaller values higher in the order. -/
  val : ℕ → ℕ
  private mem : ∃ a n, val = pt a n

namespace ScaleDcpo

private def point (a : I) (n : ℕ) : ScaleDcpo := ⟨pt a n, a, n, rfl⟩

private theorem realize (p : ℕ → ℕ) (n : ℕ) :
    ∃ x : ScaleDcpo, ∀ k < n, x.val k = p k := by
  obtain ⟨a, ha⟩ := extend ⟨n, fun k ↦ p k⟩
  exact ⟨point a 0, ha⟩

instance : Nonempty ScaleDcpo := (realize 0 0).nonempty

/-- The basic open given by bounds on an initial segment. -/
def cyl (p : ℕ → ℕ) (n : ℕ) := {x : ScaleDcpo | ∀ k < n, x.val k ≤ p k}

instance : TopologicalSpace ScaleDcpo where
  IsOpen U := ∀ x ∈ U, ∃ n, cyl x.val n ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ h1 h2 x hx := by
    obtain ⟨n, hn⟩ := h1 x hx.1
    obtain ⟨m, hm⟩ := h2 x hx.2
    exact ⟨max n m, fun y hy ↦ ⟨hn fun k hk ↦ hy k (hk.trans_le (le_max_left _ _)),
      hm fun k hk ↦ hy k (hk.trans_le (le_max_right _ _))⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hx⟩ := hx
    obtain ⟨n, hn⟩ := h s hs x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hs)⟩

private theorem open_bound (k m : ℕ) : IsOpen {x : ScaleDcpo | x.val k ≤ m} :=
  fun _ hx ↦ ⟨k + 1, fun _ hy ↦ (hy k (lt_add_one _)).trans hx⟩

/-- Specialisation is the reverse pointwise order. -/
theorem spec_iff {x y : ScaleDcpo} : SpecLE x y ↔ y.val ≤ x.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · exact fun h k ↦ h _ (open_bound k (x.val k)) (le_refl (x.val k))
  · intro h _ ho hx
    obtain ⟨n, hn⟩ := ho x hx
    exact hn fun k _ ↦ h k


private theorem eq_of_val {x y : ScaleDcpo} (h : x.val = y.val) : x = y := by
  cases x; cases y; congr

instance : T0Space ScaleDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (eq_of_val (le_antisymm (spec_iff.mp hy) (spec_iff.mp (not_not.mp h))))

instance : SecondCountableTopology ScaleDcpo := by
  let B := fun w : Word ↦ {x : ScaleDcpo | ∀ k (h : k < w.1), x.val k ≤ w.2 ⟨k, h⟩}
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨w, rfl⟩ x hx
    exact ⟨w.1, fun _ hy k hk ↦ (hy k hk).trans (hx k hk)⟩
  · intro x U hx ho
    obtain ⟨n, hn⟩ := ho x hx
    exact ⟨_, mem_range_self (f := B) ⟨n, fun k ↦ x.val k⟩,
      fun _ _ ↦ le_rfl, hn⟩

private theorem step_anti (p g : ℕ → ℕ) : Antitone (step p g) := by
  intro i j hij k
  simp only [step]
  split_ifs <;> first | exact le_rfl | exact le_max_left _ _ | omega

private theorem limit_stage (a : I) (S : Set ℕ) (hs : S.Nonempty) :
    ∃ x : ScaleDcpo, (∀ n ∈ S, x.val ≤ pt a n) ∧
      ∀ k, ∃ n ∈ S, pt a n k = x.val k := by
  obtain ⟨i, hi⟩ := hs
  rcases shape a with he|⟨b, m, he⟩
  · refine ⟨point a 0, fun n _ ↦ ?_, fun _ ↦ ⟨i, hi, ?_⟩⟩
    · rw [he n]; exact le_rfl
    · rw [he i]; rfl
  by_cases hb : BddAbove S
  · refine ⟨point a (sSup S), fun n hn ↦ ?_, fun k ↦ ⟨_, Nat.sSup_mem ⟨i, hi⟩ hb, rfl⟩⟩
    change pt a _ ≤ pt a _
    rw [he]
    exact step_anti _ _ (le_csSup hb hn)
  · refine ⟨point b m, fun n _ k ↦ ?_, fun k ↦ ?_⟩
    · change pt b m k ≤ _
      rw [he]; simp [step]; split <;> simp
    · obtain ⟨n, hn, hkn⟩ := not_bddAbove_iff.mp hb k
      exact ⟨n, hn, by rw [he]; simp [step, hkn, point]⟩

private theorem infimum (D : Set ScaleDcpo) (hn : D.Nonempty) (hd : DirectedOn SpecLE D) :
    ∃ x : ScaleDcpo, (∀ y ∈ D, x.val ≤ y.val) ∧ ∀ k, ∃ y ∈ D, y.val k = x.val k := by
  let A := {a | ∃ n, point a n ∈ D}
  have ha : A.Nonempty := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨a, n, he⟩ := x.mem
    exact ⟨a, n, eq_of_val (y := point a n) he ▸ hx⟩
  obtain ⟨a, ⟨i, hi⟩, hmin⟩ := wellFounded_lt.has_min A ha
  obtain ⟨x, hle, he⟩ := limit_stage a {n | point a n ∈ D} ⟨i, hi⟩
  refine ⟨x, fun y hy ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨z, hz, haz, hyz⟩ := hd _ hi _ hy
    obtain ⟨b, m, hem⟩ := z.mem
    have hzb := eq_of_val (x := z) (y := point b m) hem
    subst z
    have hba : b ≤ a := rank (spec_iff.mp haz)
    have hbe := hba.antisymm (le_of_not_gt (hmin b ⟨m, hz⟩))
    subst b
    exact (hle m hz).trans (spec_iff.mp hyz)
  · obtain ⟨n, hn, heq⟩ := he k
    exact ⟨point a n, hn, heq⟩

instance : DSpace ScaleDcpo where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x, hle, he⟩ := infimum D hn hd
    refine ⟨x, ⟨fun y hy ↦ spec_iff.mpr (hle y hy), fun u hu ↦
      spec_iff.mpr fun k ↦ ?_⟩, mem_closure_iff.mpr fun U ho hx ↦ ?_⟩
    · obtain ⟨y, hy, hk⟩ := he k
      exact hk ▸ spec_iff.mp (hu y hy) k
    · obtain ⟨n, hsub⟩ := ho x hx
      suffices ∃ y ∈ D, y ∈ cyl x.val n by
        obtain ⟨y, hy, hc⟩ := this
        exact ⟨y, hsub hc, hy⟩
      clear hsub
      induction n with
      | zero => exact hn.imp fun _ hy ↦ ⟨hy, fun _ hk ↦ (Nat.not_lt_zero _ hk).elim⟩
      | succ n ih =>
        obtain ⟨y, hy, hc⟩ := ih
        obtain ⟨z, hz, hzn⟩ := he n
        obtain ⟨w, hw, hyw, hzw⟩ := hd y hy z hz
        refine ⟨w, hw, fun k hk ↦ ?_⟩
        rcases (Nat.lt_succ_iff.mp hk).eq_or_lt with rfl|hl
        · exact (spec_iff.mp hzw _).trans hzn.le
        · exact (spec_iff.mp hyw k).trans (hc k hl)

instance : ScottTopologySpace ScaleDcpo where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd x hs hx ↦ ?_⟩
      obtain ⟨s, hl, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hs.eq hl
      exact (mem_closure_iff.mp hc U ho hx).mono (inter_comm _ _).subset
    intro h x hx
    by_contra hbad
    have hmiss (n : ℕ) : ∃ y ∈ cyl x.val n, y ∉ U :=
      not_subset.mp fun hn ↦ hbad ⟨n, hn⟩
    choose y hy hout using hmiss
    let g := fun k ↦ (Finset.range (k + 1)).sup fun n ↦ (y n).val k
    obtain ⟨b, m, hm⟩ := x.mem
    obtain ⟨a, ha, hg⟩ := approximate b m g
    rw [← hm] at ha
    have hanti : Antitone (pt a) := ha ▸ step_anti _ _
    have hd : DirectedOn SpecLE (range (point a)) := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact ⟨_, mem_range_self (max i j), spec_iff.mpr (hanti (le_max_left i j)),
        spec_iff.mpr (hanti (le_max_right i j))⟩
    have hl : IsSpecLUB (range (point a)) x := by
      constructor
      · rintro _ ⟨i, rfl⟩
        apply spec_iff.mpr
        change x.val ≤ pt a i
        rw [ha]
        intro k; simp only [step]; split <;> simp
      · intro z hz
        apply spec_iff.mpr
        intro k
        have hk : z.val k ≤ pt a (k + 1) k :=
          spec_iff.mp (hz _ (mem_range_self _)) k
        simpa [ha, step] using hk
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h.2 _ (range_nonempty _) hd _ hl hx
    obtain ⟨l, hl⟩ := eventually_atTop.1 hg
    let n := max i l
    have hiy : (y n).val ≤ pt a i := by
      refine le_trans ?_ (hanti (le_max_left i l))
      change (y n).val ≤ pt a n
      rw [ha]
      intro k
      by_cases hk : k < n
      · simpa [step, hk] using hy n k hk
      · have hnk := le_of_not_gt hk
        have hkg : (y n).val k ≤ g k :=
          Finset.le_sup (f := fun j ↦ (y j).val k) (Finset.mem_range.mpr (Nat.lt_succ_of_le hnk))
        exact le_trans (hkg.trans (hl k ((le_max_right i l).trans hnk)))
          (by simp [step, hk])
    exact hout n (isSaturated_iff_forall_specLE.mp h.1 _ hi _ (spec_iff.mpr hiy))

open CardinalCharacteristics

private theorem diverges (x : ScaleDcpo) : Tendsto x.val atTop atTop := by
  obtain ⟨a, n, he⟩ := x.mem
  rw [he]
  exact (DominatingScale.strictMono_family targets a).tendsto_atTop.congr' (tail a n).symm

/-- Distinct ranks give distinct points. -/
theorem not_countable : ¬Countable ScaleDcpo := by
  intro h
  have hinj : Function.Injective (fun a ↦ point a 0) := by
    intro a b hab
    have he : pt a 0 = pt b 0 := congrArg ScaleDcpo.val hab
    exact (rank he.le).antisymm (rank he.ge)
  have : Countable I := hinj.countable
  exact aleph0_lt_dominatingNumber.not_ge
    (cardinal_dominatingIndex.ge.trans (mk_le_aleph0 (α := I)))

/-- The first coordinate takes arbitrarily large values. -/
theorem not_compactSpace : ¬CompactSpace ScaleDcpo := by
  intro h
  let W := fun n ↦ {z : ScaleDcpo | z.val 0 ≤ n}
  have hcov : univ ⊆ ⋃ n, W n :=
    fun z _ ↦ mem_iUnion.mpr ⟨z.val 0, le_refl (z.val 0)⟩
  have hd : Directed (· ⊆ ·) W :=
    fun i j ↦ ⟨max i j, fun z hx ↦ (show z.val 0 ≤ i from hx).trans (le_max_left i j),
      fun z hx ↦ (show z.val 0 ≤ j from hx).trans (le_max_right i j)⟩
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover W (open_bound 0) hcov hd
  obtain ⟨z, hz⟩ := realize (fun _ ↦ n + 1) 1
  exact Nat.not_succ_le_self n ((hz 0 (by decide)).ge.trans (hn (mem_univ z)))

/-- A fresh coordinate can be arbitrarily large in any nonempty open set. -/
theorem not_coreCompactSpace : ¬CoreCompactSpace ScaleDcpo := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty ScaleDcpo)
  obtain ⟨V, ho, hx, hv⟩ := h.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  obtain ⟨k, hk⟩ := ho x hx
  let W := fun n ↦ {z : ScaleDcpo | z.val k ≤ n}
  have hcov : univ ⊆ ⋃₀ range W :=
    fun z _ ↦ mem_sUnion.mpr ⟨_, mem_range_self (z.val k), le_refl (z.val k)⟩
  obtain ⟨F, hF, hf, hsub⟩ := hv.2 _ (by rintro _ ⟨n, rfl⟩; exact open_bound k n) hcov
  have h : ∀ U ∈ F, ∃ n, W n = U := fun U hu ↦ hF hu
  choose! f hf' using h
  obtain ⟨m, hm⟩ := (hf.image f).bddAbove
  obtain ⟨z, hz⟩ := realize (fun i ↦ if i = k then m + 1 else 0) (k + 1)
  have hmem : z ∈ V := hk fun i hi ↦ by simp [hz i (by omega), hi.ne]
  obtain ⟨U, hu, hzu⟩ := hsub hmem
  rw [← hf' U hu] at hzu
  have hle : z.val k ≤ m := le_trans hzu (hm (mem_image_of_mem f hu))
  simp [hz k (by omega)] at hle


instance : PreirreducibleSpace ScaleDcpo where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨n, hn⟩ := hu x hx
    obtain ⟨m, hm⟩ := hv y hy
    obtain ⟨z, hz⟩ := realize 0 (max n m)
    exact ⟨z, trivial, hn fun k hk ↦ by simp [hz k (hk.trans_le (le_max_left n m))],
      hm fun k hk ↦ by simp [hz k (hk.trans_le (le_max_right n m))]⟩

private theorem no_top (x : ScaleDcpo) (h : ∀ y : ScaleDcpo, SpecLE y x) : False := by
  obtain ⟨k, hk⟩ := ((diverges x).eventually (eventually_ge_atTop 1)).exists
  obtain ⟨z, hz⟩ := realize 0 (k + 1)
  have hle := spec_iff.mp (h z) k
  simp [hz k (by omega)] at hle
  exact Nat.not_lt_zero k (by omega)

/-- The irreducible whole space has no generic point. -/
theorem not_soberSpace : ¬SoberSpace ScaleDcpo := by
  intro h
  have hi : IsIrreducible (univ : Set ScaleDcpo) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  exact no_top x fun _ ↦ specLE_iff_specializes.mpr (hx.specializes trivial)

/-- The coordinate zero sets are dense open with empty intersection. -/
theorem not_baireSpace : ¬BaireSpace ScaleDcpo := by
  intro h
  let U := fun k ↦ {x : ScaleDcpo | x.val k ≤ 0}
  have ho (k : ℕ) : IsOpen (U k) := open_bound _ _
  have hd (k : ℕ) : Dense (U k) := by
    obtain ⟨z, hz⟩ := realize 0 (k + 1)
    exact (ho k).dense ⟨z, (hz k (by omega)).le⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact no_top x fun y ↦ spec_iff.mpr fun k ↦
    le_trans (show x.val k ≤ 0 from mem_iInter.mp hx k) (Nat.zero_le _)

/-- There are two points with no common upper bound. -/
private theorem separated : ∃ x y : ScaleDcpo, ¬∃ z, SpecLE x z ∧ SpecLE y z := by
  by_contra! h
  have hd : DirectedOn SpecLE (univ : Set ScaleDcpo) := by
    intro x _ y _
    obtain ⟨z, hz⟩ := h x y
    exact ⟨z, trivial, hz⟩
  obtain ⟨x, hx, _⟩ := DSpace.exists_lub_and_mem_closure _ univ_nonempty hd
  exact no_top x fun y ↦ hx.1 y trivial

/-- Intersect the saturated ranges obtained by adjoining different limits. -/
theorem not_coherentSpace : ¬CoherentSpace ScaleDcpo := by
  intro h
  obtain ⟨x, y, hxy⟩ := separated
  let p := fun k ↦ min (x.val k) (y.val k)
  have hp : ∀ᶠ k in atTop, 0 < p k := by
    filter_upwards [(diverges x).eventually (eventually_ge_atTop 1),
      (diverges y).eventually (eventually_ge_atTop 1)] with k hx hy
    exact lt_min hx hy
  obtain ⟨l, hl⟩ := eventually_atTop.mp hp
  choose z hz using fun n ↦ realize (fun k ↦ if k = n + l then 0 else p k) (n + l + 1)
  have ht (w : ScaleDcpo) (hw : p ≤ w.val) : Tendsto z atTop (𝓝 w) := by
    apply tendsto_nhds.mpr
    intro U ho hu
    obtain ⟨m, hm⟩ := ho w hu
    filter_upwards [eventually_ge_atTop m] with n hn
    apply hm
    intro k hk
    rw [hz n k (by omega), ite_eq_right (show ¬ k = n + l by omega)]
    exact hw k
  let K := fun w ↦ saturation (insert w (range z))
  have hc : IsCompact (K x ∩ K y) := h.isCompact_inter _ _
    (IsCompact.saturation (ht x fun _ ↦ min_le_left _ _).isCompact_insert_range)
    (isSaturated_saturation _)
    (IsCompact.saturation (ht y fun _ ↦ min_le_right _ _).isCompact_insert_range)
    (isSaturated_saturation _)
  let W := fun k ↦ {w : ScaleDcpo | w.val k < p k}
  have ho (k : ℕ) : IsOpen (W k) :=
    fun w hw ↦ ⟨k + 1, fun _ hu ↦ lt_of_le_of_lt (hu k (lt_add_one _)) hw⟩
  have hcov : K x ∩ K y ⊆ ⋃ k, W k := by
    intro w hw
    have hhit : w ∈ saturation (range z) := by
      obtain ⟨a, ha, haw⟩ := mem_saturation_iff.mp hw.1
      obtain ⟨b, hb, hbw⟩ := mem_saturation_iff.mp hw.2
      rcases ha with rfl|ha
      · rcases hb with rfl|hb
        · exact (hxy ⟨_, haw, hbw⟩).elim
        exact mem_saturation_iff.mpr ⟨b, hb, hbw⟩
      exact mem_saturation_iff.mpr ⟨a, ha, haw⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_saturation_iff.mp hhit
    refine mem_iUnion.mpr ⟨n + l, lt_of_le_of_lt (spec_iff.mp hn _) ?_⟩
    simpa [hz n (n + l) (by omega)] using hl (n + l) (by omega)
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover W ho hcov
  let n := F.sup id + 1
  have hin (w) : z n ∈ K w :=
    mem_saturation_iff.mpr ⟨z n, Or.inr (mem_range_self _), spec_iff.mpr le_rfl⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hF ⟨hin x, hin y⟩)
  obtain ⟨hkF, hkw⟩ := mem_iUnion.mp hk
  have hkn : k < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hkF)
  change (z n).val k < p k at hkw
  rw [hz n k (by omega), ite_eq_right (show ¬ k = n + l by omega)] at hkw
  exact lt_irrefl _ hkw

end ScaleDcpo

end TopologyByExample
