export OPENAI_API_KEY=$OPENAI_API_KEY

python multi-agent.py --prove prove.txt --seed seed.txt --arch team --budget 5 --max-turns 8
