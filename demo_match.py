# Demo: opt-in compatibility score
def score(a,b):return sum(x==y for x,y in zip(a,b))/len(a)
print(score(["paper","cafe","music"],["paper","tea","music"]))
